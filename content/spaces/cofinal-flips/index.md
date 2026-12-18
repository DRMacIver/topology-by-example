---
name: Ultrafilter space from changes of single coordinates
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinalFlips.space
  module: TopologyByExample.Spaces.CofinalFlips
forms:
  subject: the ultrafilter space from changes of single coordinates
---
## Definition

Put $I=2^{\mathbb N}$ and $C=\{0,1,2\}^I$ with the product topology.
In $\beta\mathbb N$ choose a point $p$ and points $q_i$ for $i\in I$
with the following properties.

* The $q_i$ are distinct and discrete as a subspace.
* Every neighbourhood of $p$ contains all but countably many $q_i$.
* The point $p$ is outside the closure of every countable subset of the $q_i$.

Take the subspace consisting of these points and the principal ultrafilters.

## Construction

The cube $C$ is separable by the Hewitt–Marczewski–Pondiczery theorem.
Extend a dense sequence $d:\mathbb N\to C$ to a continuous surjection
$f:\beta\mathbb N\to C$. By compactness and Zorn’s lemma there is a
minimal closed $K\subseteq\beta\mathbb N$ still mapping onto $C$.
Choose $r:C\to K$ with $f\circ r$ the identity.

For each finite $F\subset I$ let $e_F$ be $0$ on $F$ and $2$ elsewhere.
Take $p$ to be a cluster point of the net $r(e_F)$ ordered by inclusion.
Then $f(p)$ is the constant zero vector.

For an open neighbourhood $U$ of $p$ put
$$U^\#=C\setminus f[K\setminus U].$$
This is open by compactness and nonempty by minimality. The operation
preserves finite intersections, so the sets $d^{-1}(U^\#)$ extend to an
ultrafilter $v$ on $\mathbb N$. Write $m_i$ for the operation of setting
coordinate $i$ to $1$. Let
$$q_i=\lim_{n\to v}r(m_i(d(n))).$$
Since $r(d(n))$ tends to $p$ along $v$, continuity gives
$f(q_i)=m_i(f(p))$. This separates the $q_i$ by their coordinates.

Given a neighbourhood of $p$, choose $U$ open about $p$ with closure
inside that neighbourhood. For each $n$ with $d(n)\in U^\#$, all but
finitely many $i$ satisfy $m_i(d(n))\in U^\#$, by the product topology.
Outside the countable union of the exceptional sets, $q_i$ therefore
lies in $\overline U$.

Finally, order a countable $A\subseteq I$ so that each member has finitely
many predecessors. Let $W$ be the open set of vectors whose first nonzero
coordinate on $A$ has value $1$. This contains $f(q_i)$ for each $i\in A$.
Each $e_F$ is in the interior of the complement of $W$. Indeed, a first
nonzero entry there is $2$, and if no such entry occurs, then $A\subseteq F$
is finite. Thus $p$ belongs to the closure of the inverse image of that
interior. Since $\beta\mathbb N$ is extremally disconnected, this closure
is an open neighbourhood of $p$ disjoint from $f^{-1}(W)$, as required.
