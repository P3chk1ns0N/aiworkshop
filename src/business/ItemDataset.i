/*------------------------------------------------------------------------
  File        : ItemDataset.i
  Purpose     : Dataset definition for Item entity
  Syntax      : {business/ItemDataset.i}
  Description : Temp-table ttItem mirrors the sports2000 Item table.
                dsItem is passed between ItemWin.w and ItemEntity.
  Author(s)   : Vladimir Pechnikov
  Created     : Wed Dec 16 2026
  Notes       : ttItem has a BEFORE-TABLE (bttItem) so that changes
                can be tracked and saved with UpdateData.
----------------------------------------------------------------------*/

/* Define temp-table for Item */
DEFINE TEMP-TABLE ttItem BEFORE-TABLE bttItem
    FIELD ItemNum AS INTEGER FORMAT "zzzzzzzzz9" INITIAL "0" LABEL "Item Num"
    FIELD ItemName AS CHARACTER FORMAT "x(25)" LABEL "Item Name"
    FIELD CatPage AS INTEGER FORMAT ">>9" INITIAL "0" LABEL "Cat Page"
    FIELD Price AS DECIMAL FORMAT "->,>>>,>>9.99" INITIAL "0" LABEL "Price"
    FIELD CatDescription AS CHARACTER FORMAT "X(200)" LABEL "Cat-Description"
    FIELD OnHand AS INTEGER FORMAT "->>>>9" INITIAL "0" LABEL "On Hand"
    FIELD Allocated AS INTEGER FORMAT "->>>>9" INITIAL "0" LABEL "Allocated"
    FIELD ReOrder AS INTEGER FORMAT "->>>>9" INITIAL "0" LABEL "Re Order"
    FIELD OnOrder AS INTEGER FORMAT "->>>>9" INITIAL "0" LABEL "On Order"
    FIELD Category1 AS CHARACTER FORMAT "x(30)" LABEL "Category1"
    FIELD Category2 AS CHARACTER FORMAT "x(30)" LABEL "Category2"
    FIELD Special AS CHARACTER FORMAT "x(8)" LABEL "Special"
    FIELD Weight AS DECIMAL FORMAT "->>,>>9.99" INITIAL "0" LABEL "Weight"
    FIELD MinQty AS INTEGER FORMAT "->>>>9" INITIAL "0" LABEL "Min Qty"
    INDEX ItemNum IS PRIMARY UNIQUE ItemNum ASCENDING.

/* Define dataset for Item */
DEFINE DATASET dsItem FOR ttItem.
