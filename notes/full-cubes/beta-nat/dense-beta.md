# Why a dense copy of βℕ rules out finitely many orbits

Suppose $K$ is a dense copy of $\beta\mathbb N$ in $X$. In ZFC the
homeomorphism group of $X$ has infinitely many orbits. This holds
without any separation assumption on $X$, and homeomorphisms may move $K$.

The [formal theorem](../../../content/theorems/dense-beta-nat-infinite-orbits.md) also excludes open orbits.
Here is a counting argument that also works for a
[countable $\pi$-base](../../../content/properties/countable-pi-weight.md).
Take a countable family $\mathcal B$ of nonempty open sets such that every
nonempty open $U$ has some $B\in\mathcal B$ with $B\subseteq\overline U$.
For each homeomorphism $f$ and $B\in\mathcal B$, choose
$c_f(B)\in\mathcal B$ contained in $\overline{f[B]}$.
There are at most $\mathfrak c$ such functions $c_f$.

If $c_f=c_g$, then $f[U]$ and $g[U]$ meet for every nonempty open $U$.
Indeed choose $B\subseteq\overline U$ as above. The nonempty open set
$c_f(B)$ lies in the closures of both $f[U]$ and $g[U]$.
Each image therefore cuts out a dense open subset of $c_f(B)$.

Now use the [regular open separation argument](../../../content/theorems/semi-hausdorff-abelian-orbits-pi-density-bound.md).
If $V$ is regular open, the open set $g[f^{-1}[V]]$ lies in $\overline V$.
Otherwise $f^{-1}[V]\cap g^{-1}[X\setminus\overline V]$ would be
nonempty open with disjoint images. Hence $g[f^{-1}[V]]\subseteq V$.
Interchanging $f$ and $g$ proves that $f(x)$ and $g(x)$ belong to the
same regular open sets for every $x$. In any one orbit there are at most
$\mathfrak c$ distinct lists of regular open memberships.

For the dense copy $K$, choose an open $B_n$ in $X$ meeting $K$ in just
the principal ultrafilter $n$. The principal ultrafilters are dense in $X$.
Each nonempty open $U$ therefore contains some $n$, and $B_n\subseteq\overline U$
since every open set meeting $B_n$ contains $n$. This gives the required
countable family. Distinct points of $K$ have disjoint relative open
neighbourhoods. Their open lifts to $X$ must still be disjoint by density.
Taking the interior of the closure of one lift gives a regular open
separator. Thus $K$ has $2^{\mathfrak c}$ distinct lists, more than
finitely many orbits can supply.

In particular, a supplier for (b) must put a nonempty open set outside
the closure of each copy of $\beta\mathbb N$. Under the required
semiregularity, regular opens distinguish the points of any embedded
Hausdorff space. Therefore a supplier for (b) also needs uncountable
$\pi$-weight and hence, given its countable $\pi$-character, must be
[nonseparable](../../../content/theorems/countable-pi-character-separable-implies-countable-pi-weight.md).

This argument was written by Codex (OpenAI GPT-6) working under the
direction of Evgenii Pavlov. It uses the regular open argument from
Deklan Webster's work following David R. MacIver.
