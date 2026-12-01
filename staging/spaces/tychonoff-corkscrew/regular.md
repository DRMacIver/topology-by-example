---
value: true
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: 'Example 90, items 1–2'}
---
Write $q:Z\to X$ for the quotient map from the planks and the two ends
before gluing. The space $Z$ is regular. Each plank is a clopen regular
subspace, and the full tails including their respective ends are clopen
neighbourhood bases at the ends.

The map $q$ is closed. If $C$ is closed in $Z$, the preimage of $q(C)$
on each plank is its own part of $C$ together with the parts of $C$ on
the two adjacent shared edges. All three pieces are closed in the plank.
A full tail disjoint from $C$ contains a tail one plank shorter disjoint
from $q^{-1}(q(C))$. This proves closedness at the ends as well.

For $x$ in an open set $O\subseteq X$, the fibre $q^{-1}(x)$ is finite.
By regularity of $Z$ choose an open set $V$ containing the fibre with
$\overline V\subseteq q^{-1}(O)$, using a finite union of shrinking
neighbourhoods. Then $X\setminus q(Z\setminus V)$ is an open
neighbourhood of $x$ contained in the closed set $q(\overline V)\subseteq O$. $\blacksquare$
