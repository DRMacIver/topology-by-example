---
name: Continuous images of Rothberger spaces
kind: general
concerns:
  properties:
  - rothberger
status: lean
lean: TopologyByExample.CoverGames.Wins.rothberger_image
---
## Statement

A continuous image of a [Rothberger](../properties/rothberger.md)
space is Rothberger.

## Proof

Given a sequence of open covers of the image, pull each cover back along
the map. Select one inverse image from each cover so as to cover the
domain. The corresponding original open sets cover the image.
$\blacksquare$
