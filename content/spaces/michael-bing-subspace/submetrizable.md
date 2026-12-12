---
value: true
status: lean
lean: TopologyByExample.BingExampleG.michael_submetrizable
---
For each rational $q$, inspect the two coordinates indexed by $(-\infty,q)$ and $[q,\infty)$. Return a first symbol if the first coordinate is one and a second symbol if only the second is one. If both are zero, return the vector itself as a distinct label. Give the labels and symbols the discrete topology. This map is locally constant since each principal evaluation accepts exactly one side and the other vectors are isolated.

The countably many maps separate principal evaluations by rational cuts. Every finite-support vector misses both sides of some cut, so its label distinguishes it from every other vector. The product map is therefore a continuous injection into a countable product of discrete spaces, which is metrizable. $\blacksquare$
