---
name: Second-countable countable dense homogeneous spaces are metrizable
kind: implication
hypotheses: [second-countable, countable-dense-homogeneous]
conclusion: metrizable
status: lean
lean: TopologyByExample.OpenProblems.Solutions.CdhSeparation.metrizable_of_secondCountable_cdh
---
## Statement

Every [second-countable](../properties/second-countable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is
[metrizable](../properties/metrizable.md).

## Proof

If $X$ is empty there is nothing to prove. Otherwise let $X$ be second countable and countable dense homogeneous,
and fix a countable base $\mathcal{B}$ of nonempty open sets. Since
[second countable spaces are separable](second-countable-implies-separable.md) and
[separable countable dense homogeneous spaces are T₁](separable-cdh-implies-t1.md), $X$ is T₁. We show that $X$ is
Hausdorff and then that it is regular. Write $\partial V = \overline{V} \setminus V$ for the boundary of an open set
$V$.

*Claim 1: some countable dense set $E$ meets $\partial V$ in a finite set for every $V \in \mathcal{B}$.* List
$\mathcal{B}$, with repetitions if it is finite, as $V_0, V_1, \dots$. The boundary of an open set is closed
with empty interior, so for each $n$ there is a point $p_n \in V_n$ outside $\partial V_0 \cup \dots \cup \partial V_n$. The set $E$ of all
$p_n$ is dense, and $E \cap \partial V_k \subseteq \{p_n : n < k\}$.

*Claim 2: if $W$ is open and $x \in W$, then $\overline{V} \setminus W$ is finite for some open $V$ containing $x$.*
Suppose not. For each $U \in \mathcal{B}$ containing $x$ choose a countably infinite set
$S_U \subseteq \overline{U} \setminus W$. The union of $E$ and all the sets $S_U$ is countable and dense, so there
is a homeomorphism $f : X \to X$ mapping it onto $E$. Choose $A \in \mathcal{B}$ with $f(x) \in A \subseteq f(W)$,
and then $U \in \mathcal{B}$ with $x \in U \subseteq f^{-1}(A)$. Let $y \in S_U$. Then $f(y) \in E$, and
$f(y) \in \overline{A}$ because $y \in \overline{U}$. Also $f(y) \notin A$, because $y \notin W$. So $f$ maps the
infinite set $S_U$ injectively into the finite set $E \cap \partial A$, a contradiction.

*Claim 3: $X$ is Hausdorff.* For $x \in X$ let $C(x)$ be the set of points that lie in $\overline{U}$ for every open
$U$ containing $x$. A point $y$ is in $C(x)$ exactly when $x$ and $y$ have no disjoint neighbourhoods. The set $C(x)$
is countable. Indeed, if $V \in \mathcal{B}$ contains $x$, then by Claim 2 there is an open $U$ containing $x$ with
$\overline{U} \setminus V$ finite, and $C(x) \subseteq \overline{U}$, so $C(x) \setminus V$ is finite. As $X$ is T₁,
every point of $C(x)$ other than $x$ is outside some such $V$.

Suppose that $y \in C(x)$ for some $y \ne x$. Let $D$ be a countable dense set. Put $D_0 = D$ and
$D_{n+1} = \bigcup_{z \in D_n} C(z)$, and let $D^* = \bigcup_n D_n$, which is countable and dense. The set
$S = (D \setminus \{y\}) \cup \{x\}$ is also countable and dense. Indeed, let $U$ be a nonempty open set. The set
$U \setminus \{y\}$ is open, since $X$ is T₁, and nonempty, since otherwise $\{y\}$ would be open and $\{y\}$ and
$X \setminus \{y\}$ would be disjoint neighbourhoods of $y$ and $x$. So $U \setminus \{y\}$ meets $D$. Hence there is
a homeomorphism $f : X \to X$ with $f(S) = D^*$. Then $f(x) \in D_n$ for some $n$, and $f(y) \in C(f(x))$, since $f$ is
a homeomorphism. So $f(y) \in D_{n+1} \subseteq f(S)$, and $y \in S$. This contradicts the choice of $S$.

*Claim 4: $X$ is regular.* Let $W$ be open and $x \in W$. By Claim 2 there is an open $V$ containing $x$ for which
$F = \overline{V} \setminus W$ is finite. As $X$ is Hausdorff and $x \notin F$, there are disjoint open sets
$A \supseteq F$ and $B \ni x$. Then $\overline{V} \setminus A$ is a closed set contained in $W$, and it contains the
neighbourhood $V \cap B$ of $x$.

Since [regular Hausdorff second countable spaces are metrizable](regular-t2-second-countable-implies-metrizable.md),
$X$ is metrizable. $\blacksquare$
