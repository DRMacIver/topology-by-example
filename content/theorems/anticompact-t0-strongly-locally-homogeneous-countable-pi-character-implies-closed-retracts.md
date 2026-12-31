---
name: Anticompact T₀ strongly locally homogeneous spaces with countable π-character have closed retracts
kind: implication
hypotheses:
  - anticompact
  - t0
  - strongly-locally-homogeneous
  - countable-pi-character
conclusion: closed-retracts
status: lean
lean: TopologyByExample.closedRetracts_of_anticompact_t0_slh_countablePiCharacter
---
## Statement

Every [anticompact](../properties/anticompact.md), [T₀](../properties/t0.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space with [countable π-character](../properties/countable-pi-character.md) has [closed retracts](../properties/closed-retracts.md).

## Proof

Because [Hausdorff spaces have closed retracts](t2-implies-closed-retracts.md), it suffices to show that $X$ is Hausdorff.

First, we show that $X$ is T₁. Write $a \le b$ for the specialisation order ($a \in \overline{\{b\}}$, equivalently that every open set containing $a$ contains $b$). Suppose $x \le y$. Applying strong local homogeneity to the open set $X$ and the points $x, y$ (every open set containing $x$ contains $y$) yields an autohomeomorphism $e$ of $X$ with $e(x) = y$. The saturation $S = \{z \in X : x \le z\}$ is compact: any open cover of $S$ contains a set $O$ with $x \in O$, and by definition of the specialisation order $S \subseteq O$. Since $X$ is anticompact, $S$ is finite. Moreover, $e(S) = \{z \in X : y \le z\} \subseteq S$ by continuity of $e$ and transitivity of $\le$. Because $e$ is injective and $S$ is finite, $e(S) = S$, so $x \in e(S)$ and hence $y \le x$. By T₀, $x = y$. Thus $X$ is T₁, and therefore R₀.

Now suppose for a contradiction that $X$ is not Hausdorff, and choose distinct points $x, y \in X$ with no disjoint open neighbourhoods. The points are topologically distinguishable by $T_0$. Apply the
[component theorem for strongly locally homogeneous $R_0$ spaces](strong-local-separation-component.md)
to this pair. The set $C$ of all points $z \in X$ that cannot be separated from $x$ by disjoint open neighbourhoods equals the connected component of $x$, is clopen in $X$, and is hyperconnected (any two nonempty open sets meeting $C$ intersect inside $C$). In particular, $x, y \in C$.

Every nonempty open subset $U \subseteq C$ is infinite: if $U$ were finite, then for any $u \in U$ the set $U \setminus \{u\}$ would be closed (by T₁), so $\{u\} = U \setminus (U \setminus \{u\})$ would be open; picking $w \in C \setminus \{u\}$ (possible since $x, y \in C$ are distinct), the disjoint open sets $\{u\}$ and $X \setminus \{u\}$ would both meet $C$, contradicting hyperconnectedness.

Take a countable local π-base $\mathcal{B}$ of nonempty open sets at $x$, and let $\mathcal{B}' = \{W \in \mathcal{B} : W \subseteq C\}$. Since $C$ is an open neighbourhood of $x$, $\mathcal{B}'$ is a nonempty countable local π-base at $x$; enumerate it (with repetitions if finite) as $(B_n)_{n \in \mathbb{N}}$. Define open sets $V_n \subseteq C$ recursively by $V_0 = B_0$ and $V_{n+1} = V_n \cap B_{n+1}$. By hyperconnectedness of $C$, each $V_n$ is nonempty and open in $C$, hence infinite. We may therefore choose points $f(n) \in V_n \setminus \{f(0), \dots, f(n-1)\}$ recursively, making $f : \mathbb{N} \to X$ injective. Then $K = \{x\} \cup \{f(n) : n \in \mathbb{N}\}$ is infinite and compact: any open cover of $K$ contains an open set $U_0$ with $x \in U_0$, which contains some $B_N$ and therefore contains $f(n) \in V_n \subseteq B_N$ for all $n \ge N$, leaving only the finitely many points $f(0), \dots, f(N-1)$ to be covered. This contradicts anticompactness. $\blacksquare$
