---
value: true
status: lean
lean: TopologyByExample.PointedIrrationalExtension.secondCountableTopology
references:
  - {source: steen-seebach-2e, locator: "Examples 66–69, item 9, p. 89"}
---
Let $\mathcal{B}$ consist of the sets $\{q\} \cup (\mathbb{P} \cap (a, b))$ with $q$ rational and
$a < q < b$ rational, and the sets $\mathbb{P} \cap (a, b)$ with $a < b$ rational. It is countable,
since $\mathbb{Q}$ is countable, and its members are open: the first are generating sets, and
$\mathbb{P} \cap (a, b)$ is the intersection of the open sets $\mathbb{P}$ and $(a, b)$.

Let $W$ be open and $x \in W$. Then $W$ contains $x$ and $\mathbb{P} \cap U$ for some Euclidean open
set $U$ containing $x$; choose rationals $a < x < b$ with $(a, b) \subseteq U$. If $x$ is
irrational, then $x \in \mathbb{P} \cap (a, b) \subseteq W$. If $x$ is rational, then
$x \in \{x\} \cup (\mathbb{P} \cap (a, b)) \subseteq W$. So $\mathcal{B}$ is a base.
$\blacksquare$
