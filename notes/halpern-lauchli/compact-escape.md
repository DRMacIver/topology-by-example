# Escaping compact sets

Let $X$ be Hausdorff and $k$-Menger. Suppose every point belongs to some
compact $G_\delta$ set, as happens in particular if points are $G_\delta$.
For $f:\omega\to X$ and $S\subseteq\omega$, either $f[S]$ is contained
in a compact set or there is an infinite $T\subseteq S$ and an open
cover $\mathcal W$ of $X$ such that
$$
 \{n\in T:f(n)\in W\}\quad\text{is finite for every }W\in\mathcal W.
$$
Consequently the same finiteness holds for **every compact set**. In fact
it holds for every $B\ll X$, where $B\ll X$ means that every open cover
of $X$ has a finite subfamily covering $B$.

The [escape lemma](../../content/theorems/compact-escape-k-menger.md)
and the [compact bounds conclusion](../../content/theorems/compact-bounds-gdelta-cover.md)
are checked in [CompactEscape.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/CompactEscape.lean).

## Proof

Write $I$ for the ideal of compactly bounded traces of $f$, and assume
$S\notin I$. Choose an ultrafilter $U$ containing $S$ and disjoint from
$I$. The image of $U$ has at most one limit. Fix a compact $G_\delta$
set $K$ containing this limit if it exists, and use $K=\varnothing$
otherwise. Outside $K$ every point has an open neighbourhood $O$ with
$f^{-1}(O)\notin U$. Since $X$ is
Lindelöf and $X\setminus K$ is $F_\sigma$, countably many such open
sets $O_i$ cover $X\setminus K$.

The decreasing sets
$$
 R_n=S\setminus\bigcup_{i\le n} f^{-1}(O_i)
$$
belong to $U$. Apply the project's compact-trace diagonal lemma for
$k$-Menger spaces to get $D\subseteq S$ outside $I$ with $D\subseteq^* R_n$
for every $n$. Thus each $O_i$ catches just finitely many terms from $D$.

Some open neighbourhood $V$ of $K$ misses infinitely many terms from $D$.
Otherwise $K\cup f[D]$ would be compact. Indeed a finite part of any open
cover covers $K$, and its union leaves only finitely many more points
to cover. This contradicts $D\notin I$. Take $T=D\setminus f^{-1}(V)$ and
$\mathcal W=\{V\}\cup\{O_i:i\in\omega\}$.

## Compact bounds and escaping levels

* The existing compact-trace Ramsey theorem gets escape from the
  analyticity of the family of trace codes. Here the hypothesis is on
  the space, with no descriptive-set-theoretic condition on those codes.
  The argument uses the same diagonal selection as the positive-level
  theorem. It needs only a positive pseudointersection at that step.
* Every $B\ll X$ has a compact bound. This follows for sequences in $B$
  by the finite-subcover contradiction above, and then for all of $B$ by
  the project's sequence reduction for $k$-Lindelöf spaces. In particular
  a countable cover by such sets gives $\sigma$-compactness. A winning
  Markov strategy for the $k$-Menger game gives hemicompactness by applying
  compact bounds to the project's countable cofinal family of such sets.
* Now apply the product theorem inside $T$. The resulting infinite set
  $A$ of levels and every infinite set of successful indices in it meet
  every compact set only finitely often under $f$. With histories,
  merely requiring $A$ to have no compact bound would not by itself
  give this conclusion for the successes.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
