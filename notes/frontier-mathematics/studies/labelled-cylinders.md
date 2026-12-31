# A point-countable base from labelled cylinders

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Proposed construction.** This is an informal note.

**Required**  [Has a point-countable base](../../../content/properties/point-countable-base.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

## Review of the argument

Give each sequence of cylinders a distinct coordinate label and add limits for its tails. The labels control the number of basic neighbourhoods containing each point. Sequences skipped during the recursion have to be caught at earlier limits to rule out unbounded continuous functions. The finite-initial-piece argument in the clopen dichotomy and the pullback of point countability are worth extracting separately.

## Working argument

**Yes.** We construct a dense subspace of the form $D=I^{\mathbb N}$, with $I$ an uncountable discrete set, and add points whose neighborhoods contain tails of sequences of cylinders. We use a different coordinate value to mark each sequence, so each member of $D$ can belong to the neighborhoods of only countably many added points.

Take $I=2^{\mathbb N}$ as a set, with the discrete topology, and give $D$ the product topology. Write $[s]$ for the cylinder of all infinite strings extending a finite string $s$ over $I$, and $s^\frown i$ for appending $i\in I$ to $s$.

Consider all sequences $\sigma=(s_n)_{n\in\mathbb N}$ of finite strings for which there exist a finite string $r$ and pairwise distinct $i_n\in I$ such that $s_n$ extends $r^\frown i_n$ for each $n$. There are at most $|I|$ such sequences, since $|I|^{\aleph_0}=|I|$. Assign them distinct labels $\ell_\sigma\in I$. Define

$$
C_{\sigma,n}=[s_n^\frown\ell_\sigma],\qquad
V_{\sigma,k}=\bigcup_{n\ge k} C_{\sigma,n}.
$$

Each $V_{\sigma,k}$ is clopen in $D$. Indeed, it lies in the clopen set $[r]$, and on each clopen piece $[r^\frown i]$ of $[r]$ it is either empty or a single cylinder.

Well-order the sequences and process them in that order. Skip $\sigma=(s_n)$ if there is a previously accepted $\tau$ such that for every $k$,

$$
V_{\tau,k}\cap[s_n]\ne\varnothing\quad\text{for infinitely many }n.
$$

Otherwise accept $\sigma$. In particular, for any two different accepted sequences $\sigma,\tau$ there are $a,b$ with

$$
V_{\sigma,a}\cap V_{\tau,b}=\varnothing.
$$

Indeed, if $\sigma$ came later, some $V_{\tau,b}$ met only finitely many of the $[s_n]$, and we can take $a$ past those indices.

Let $\mathcal F$ consist of all cylinders and all $V_{\tau,k}$ for accepted $\tau$. For every accepted $\sigma$ and every $F\in\mathcal F$, **either $F$ contains all sufficiently late $C_{\sigma,n}$ or it misses all sufficiently late $C_{\sigma,n}$**. For a cylinder $[t]$, if $t$ is a prefix of the common string $r$ for $\sigma$, it contains every $C_{\sigma,n}$. Otherwise it meets at most one, by the distinctness of the $i_n$. For $F=V_{\sigma,k}$ the assertion is immediate. For $F=V_{\tau,k}$ with $\tau\ne\sigma$, choose $a,b$ as above. The portion of $F$ indexed by $j\ge\max(k,b)$ misses $V_{\sigma,a}$, and the remaining portion is a finite union of cylinders, to which the cylinder argument applies.

Form $X$ by adjoining to $D$ a distinct point $p_\sigma$ for each accepted sequence. For $F\in\mathcal F$ put

$$
\widehat F=F\cup\{p_\sigma:C_{\sigma,n}\subseteq F
                         \text{ for all sufficiently large }n\}.
$$

This operation preserves inclusions and disjointness, since the $C_{\sigma,n}$ are nonempty. The sets $\widehat F$ form a base. They cover $X$, and if $d\in D$ belongs to two of them, a cylinder about $d$ inside the intersection of their traces on $D$ lifts to a basic set inside their intersection. If $p_\sigma$ belongs to both, then some $V_{\sigma,k}$ is contained in both traces, and $\widehat V_{\sigma,k}$ contains $p_\sigma$. Thus the lifted cylinders give local bases at points of $D$, and the $\widehat V_{\sigma,k}$ give a local base at $p_\sigma$.

Every $\widehat F$ is clopen. At a point of $D$ outside it, use a cylinder disjoint from $F$ and lift it. At $p_\sigma$ outside it, the dichotomy just proved gives a $V_{\sigma,k}$ disjoint from $F$, whose lift is again disjoint from $\widehat F$. This proves zero-dimensionality. Also $D$ is dense, since every basic set has nonempty trace, and its subspace topology is the product topology.

For $d\in D$, only countably many cylinders contain $d$, and membership in $V_{\sigma,k}$ requires that $\ell_\sigma$ occur among the entries of $d$. Thus only countably many basic sets contain $d$. For each $p_\sigma$, choose $d_n\in C_{\sigma,n}$ for every $n$. Every basic set containing $p_\sigma$ contains all sufficiently late $d_n$, so the family of such basic sets is contained in the countable union of the families at the $d_n$. This gives a point-countable base. Moreover, choosing one point of $D$ for each possible first coordinate gives an uncountable discrete subspace, so $X$ is not hereditarily separable.

Finally, suppose $f:X\to\mathbb R$ is continuous and $g=|f|$ is unbounded. By density, $g$ is unbounded on $D$. There exists a finite string $r$ such that $g$ is unbounded on $[r]$ but bounded on each $[r^\frown i]$. Otherwise, starting at the empty string and repeatedly extending by one coordinate while retaining unboundedness would give a point of $D$ on whose every basic cylinder $g$ is unbounded, contradicting continuity.

We can therefore choose distinct $i_n$ and strings $s_n$ extending $r^\frown i_n$ such that $g>n$ throughout $[s_n]$. At each step the finitely many previously used pieces have bounded union of images, so some unused piece has a point with $g>n$, and continuity gives the cylinder. This is a sequence $\sigma$ considered in the construction. If accepted, each $V_{\sigma,k}$ contains $C_{\sigma,n}\subseteq[s_n]$ for every $n\ge k$, so $g$ is unbounded in every neighborhood of $p_\sigma$. If skipped, some accepted $\tau$ has every $V_{\tau,k}$ meeting infinitely many $[s_n]$, so $g$ is unbounded in every neighborhood of $p_\tau$. Both cases contradict continuity. Hence $X$ is pseudocompact.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
