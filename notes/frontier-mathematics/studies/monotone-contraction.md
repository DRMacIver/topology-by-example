# Monotone normality and the last return of a contraction

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Proposed obstruction.** This is an informal note.

**Required**  [Compact](../../../content/properties/compact.md) · [Locally contractible](../../../content/properties/locally-contractible.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Fréchet–Urysohn](../../../content/properties/frechet-urysohn.md)

## Review of the argument

The representation of a compact Hausdorff monotonically normal space as an ordered image is a substantial external input. The proof then has two separable parts. Failure of sequential approximation gives an ordinal copy with disjoint images of successive initial and final segments. Synchronising the last return times of a local contraction on a closed unbounded set conflicts with the monotone normality operator.

## Working argument

**No.** Every compact, locally contractible, monotonically normal space is Fréchet–Urysohn.

We use one classical representation theorem, Nikiel's conjecture as proved by M. E. Rudin. Every compact Hausdorff monotonically normal space is a continuous image of a compact linearly ordered space with its order topology. The Hausdorff hypothesis holds here, since for distinct points the operator applied at each point to the complement of the other gives disjoint neighbourhoods.

##### Failure of the sequence property gives an ordinal subspace

Suppose that $p\in\overline A$ and no sequence in $A$ converges to $p$. In particular $p\notin A$. Write $f:K\to X$ for the continuous surjection from the representation theorem. Set $B=f^{-1}(A)$ and $F=f^{-1}(\{p\})$. The compact image $f[\overline B]$ is closed and contains $A$, so there is a point $z\in F\cap\overline B$. Reversing the order if necessary, $B$ approaches $z$ from below.

Some interval $(a,z)$ misses $F$. Otherwise we could choose

$$
b_0<c_0<b_1<c_1<\cdots<z,\qquad b_i\in B,\quad c_i\in F.
$$

Both sequences converge to their common supremum by compactness and the order topology. The supremum belongs to $F$, so $f(b_i)\to p$, a contradiction. Also no countable subset below $z$ is cofinal there, since then we could choose an increasing sequence from $B$ converging to $z$.

Choose $u_0\in(a,z)$ and construct a strictly increasing family $u_\alpha$ for $0\le\alpha\le\omega_1$. At a limit take the supremum of the earlier terms. This stays below $z$ at every countable stage. Given $u_\alpha<z$, the compact set $f[[u_0,u_\alpha]]$ misses $p$. Its inverse image therefore misses a neighbourhood of $z$, and we can choose $u_{\alpha+1}\in(u_\alpha,z)$ such that

$$
f[[u_{\alpha+1},z]]\cap f[[u_0,u_\alpha]]=\varnothing.
$$

Thus $e_\alpha=f(u_\alpha)$ gives a continuous injection of $[0,\omega_1]$ into $X$, continuous at limits by construction. It is an embedding by compactness.

##### A contraction of a tail contradicts the operator condition

Take an open contractible neighbourhood of $e_{\omega_1}$. It contains all $e_\alpha$ for $\delta\le\alpha\le\omega_1$ for some countable $\delta$. Restrict a contraction to obtain a continuous map

$$
H:[\delta,\omega_1]\times[0,1]\longrightarrow X,
 \qquad H(\alpha,0)=e_\alpha,\qquad H(\alpha,1)=q.
$$

Let $L=H[\{\omega_1\}\times[0,1]]$. Only boundedly many countable indices have $e_\alpha\in L$. Indeed $L$ is first countable. For each point, take all finite unions of basic open intervals in the parameter interval covering its compact fibre, using a countable base. The complements in $L$ of the images of their complements form a countable neighbourhood base, since the map onto $L$ is closed. Unboundedly many such indices would therefore give a sequence of their points tending to $e_{\omega_1}$, impossible since countably many countable ordinals are bounded. Increase $\delta$ so that $e_\alpha\notin L$ for $\delta\le\alpha<\omega_1$.

For each such index define the last return time

$$
r_\alpha=\max\{s\in[0,1]:H(\alpha,s)=e_\alpha\}.
$$

It exists by closedness and is less than $1$ since $q\in L$. For every rational $b\in[0,1]$, the set of indices with $r_\alpha\ge b$ is closed in $[\delta,\omega_1)$, by projecting the closed equality condition with time restricted to the compact interval $[b,1]$. If bounded, its complement contains a closed unbounded tail. Otherwise the set itself is closed unbounded. Intersect these countably many chosen closed unbounded sets to obtain a closed unbounded set $C$ on which the times all have one value $r<1$. Here countable intersections remain unbounded because above any starting ordinal one can choose a strictly increasing sequence visiting each set infinitely often and take its countable supremum.

For each $\alpha\in C$ choose an open neighbourhood $U_\alpha$ of $e_\alpha$ with closure missing $L$, using compact Hausdorff regularity. There is a countable $d_\alpha>\alpha$ such that

$$
H(\beta,s)\notin U_\alpha\qquad(\beta\ge d_\alpha,\ 0\le s\le1).
$$

Indeed the inverse image of the closure projects to a compact set missing $\omega_1$. Fix a sequence $s_n>r$ decreasing to $r$. By continuity, for each $\alpha\in C$ some $n$ satisfies

$$
H(\alpha,s_n)\in\mu(e_\alpha,U_\alpha).
$$

One fixed $s=s_n$ works for an unbounded subset of $C$. From it choose an increasing sequence $\alpha_i$ with $\alpha_{i+1}\ge d_{\alpha_i}$. Its supremum $\lambda$ belongs to $C$.

Now $y=H(\lambda,s)\ne e_\lambda$ by the last return condition. Choose an open neighbourhood $V$ of $y$ whose closure misses $e_\lambda$. For large $i$, $e_{\alpha_i}\notin V$, while $H(\alpha_i,s)\in\mu(y,V)$ by continuity. This latter point also belongs to $\mu(e_{\alpha_i},U_{\alpha_i})$, even though $y\notin U_{\alpha_i}$ by the bound on $d_{\alpha_i}$. This contradicts monotone normality.

Thus the assumed failure of Fréchet–Urysohn is impossible. The empty space satisfies it vacuously as well.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
