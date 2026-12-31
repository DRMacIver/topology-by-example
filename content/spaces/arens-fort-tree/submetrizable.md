---
value: true
status: lean
lean: instance
---
Map the space into a countable product of copies of the discrete
two-point space. Use two families of coordinates.

* Read one bit at a time from a tip $x$ or from the word $s$ of an
  isolated point $(s,k)$, padding $s$ with zeros. Each bit is continuous
  at $x$ because it is constant on all sufficiently late rows along $x$.
* For each isolated point take the indicator of its singleton. These
  singletons are [clopen](zero-dimensional.md).

The bits distinguish the tips, and the indicators distinguish each
isolated point from every other point. The resulting continuous
injection pulls the product topology back to a coarser metrizable
topology. $\blacksquare$
