---
name: Composants of continua are dense
kind: general
status: lean
lean: TopologyByExample.dense_composant
references:
- source: nadler-continuum-theory
  locator: 11.14, p. 203
---
## Statement

A *subcontinuum* of a space is a compact connected subset. For a point $x$ of a compact Hausdorff space $X$, the *composant* $C(x)$ is the union of all proper subcontinua of $X$ containing $x$. If $X$ is connected and has at least two points, then $C(x)$ is dense in $X$ for every $x \in X$.

## Proof

Let $x \in X$ and let $U \subseteq X$ be a nonempty open set. If $x \in U$, then $\{x\}$ is a proper subcontinuum of $X$ (because $X$ has at least two points), so $x \in C(x) \cap U$.

Suppose instead that $x \notin U$. Pick a point $y \in U$. Because $X$ is compact and Hausdorff, it is regular, so there is an open neighbourhood $V$ of $y$ with $\overline{V} \subseteq U$. In particular $V$ is nonempty and $x \notin \overline{V}$, hence $x \in X \setminus V$. Let $K$ be the connected component of $x$ in the closed set $X \setminus V$. Then $K$ is closed in $X \setminus V$, hence closed in $X$ and compact; it is connected, contains $x$, and misses the nonempty set $V$, so $K$ is a proper subcontinuum containing $x$ and therefore $K \subseteq C(x)$. By the [boundary bumping lemma](sierpinski-theorem.md) applied to $D = X$ and the open set $V$, $K$ meets $\overline{V} \subseteq U$. Thus $C(x) \cap U$ is nonempty, proving that $C(x)$ is dense in $X$. $\blacksquare$
