# The diagonal in a space with half-space charts

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Two partial arguments.** This is an informal note.

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Locally a Euclidean half-space](../../../content/properties/locally-euclidean-half-space.md) · [Normal](../../../content/properties/normal.md)

**Excluded**  [Submetrizable](../../../content/properties/submetrizable.md)

## Review of the argument

No global countability hypothesis on the charts is assumed. One argument reduces the problem to obtaining a suitable development. A closed discrete family of compact pieces lets one encode each level into a countable cube. A further function for each pair of levels separates points across levels. Without it the Tietze extensions can accidentally identify two points.

The other argument examines points where all the relevant stars have noncompact closure. If every closed discrete set is countable, a maximal family separated by one cover is countable. One must still deal with points escaping every countable family of charts. An example on the plane shows what goes wrong with a particular choice of covers. It does not rule out better covers. In higher dimensions a nondegenerate continuum in a chart may have empty interior.

## Closed levels and developments

I get a negative answer in dimensions at most one, and a reduction in arbitrary dimension. I cannot settle existence in higher dimensions.

Let $X$ satisfy the three positive hypotheses. It is Hausdorff because the local models give $T_1$ and normality then separates distinct points. It is locally compact and locally path connected. Its components are open and closed, so we may work in a single connected component. Continuous injections of all components into metric spaces combine by taking the metric disjoint union, truncating each metric at 1 and using distance 2 between components.

**Reduction.** On such a component the following are equivalent.

1. There is a continuous injection into a metric space.
2. There are decreasing open neighborhoods $G_n$ of the diagonal for which


$$
\bigcap_n \overline{G_n[x]}=\{x\}\quad(x\in X),
   \qquad G_n[x]=\{y:(x,y)\in G_n\}.
$$

3. There are open covers $\mathcal U_n$ such that the stars
   $\operatorname{St}(x,\mathcal U_n)=\bigcup\{U\in\mathcal U_n:x\in U\}$
   form a neighborhood base at every $x$.

Here we reuse $X$ for the component. Condition 1 gives 2 by pulling back the relations of distance less than $1/n$.

For 2 implies 3 take as $\mathcal U_n$ all path-connected open $U$ with $U\times U\subseteq G_n$. Local path connectedness and openness give a cover. Given $x$ and a neighborhood $W$, take an open $V$ containing $x$ with compact closure contained in $W$. The compact boundary of $V$ misses $\overline{G_n[x]}$ for some $n$, by nestedness and 2. Every member containing $x$ lies in $G_n[x]$, hence stays in $V$ by connectedness.

For the converse, first $|X|\leq\mathfrak c$. Start from one nonempty chart and at each successor step add a chart around every point of the closure of the open union so far. Take unions at limits and stop at $\omega_1$. Each closure taken has size at most $\mathfrak c$, since first countability gives sequential limits and Hausdorffness makes them unique. Each chart has size at most $\mathfrak c$, so the bound persists. The final open union is closed because any sequence in it is contained in an earlier stage. Connectedness gives the claim.

Well-order a cover by relatively compact open charts $(V_i)_{i\in I}$. Put

$$
K_{i,n}=\{x:\operatorname{St}(x,\mathcal U_n)\subseteq V_i\}
            \setminus\bigcup_{j<i}V_j .
$$

The set in braces is closed, since its complement is the union of members of $\mathcal U_n$ meeting $X\setminus V_i$. Thus $K_{i,n}$ is compact and contained in $V_i$. For fixed $n$ this family is discrete. Indeed any member of $\mathcal U_n$ meeting $K_{i,n}$ lies inside $V_i$, so cannot also meet $K_{j,n}$ for $j>i$. These compact sets cover $X$ over all $n$, by applying 3 to the first chart containing each point.

Let $F_n=\bigcup_i K_{i,n}$, a closed set by discreteness. Each $F_n$ admits a continuous injection into the countable cube. Indeed, assign the nonempty compact pieces distinct infinite binary sequences, possible by the cardinal bound and disjointness. On each piece use its constant code together with countably many coordinates embedding that compact metrizable piece into the cube. These maps combine continuously by discreteness. Extend all coordinates from $F_n$ by Tietze.

For each ordered pair $m,n$, define on each $K_{i,m}$ the distance, in its own metric, to $K_{i,m}\cap F_n$, truncated at 1 and taken to be 1 for empty intersection. These functions combine continuously on $F_m$, and setting the function to zero on $F_n$ gives a continuous function on $F_m\cup F_n$ by closed pasting. Extend by Tietze again. Given distinct points $x,y$, take $x\in F_m$ and $y\in F_n$. If $x\in F_n$, the coordinates for $F_n$ distinguish them. Otherwise the distance function for $m,n$ does. Thus the countable product of all these functions witnesses 1.

**Consequence for the given diagonal.** Take any decreasing sequence of open neighborhoods $G_n$ with intersection the diagonal, and form the path-connected covers above. If $X$ is not submetrizable, 3 fails for these covers. There are $x$ and a neighborhood $W$ such that every star at $x$ reaches outside $W$. Choose $V$ as above. For each $n$ a path in a single member through $x$ reaches outside $W$. Stop it at its first exit from $V$, obtaining a compact connected set $C_n\subseteq \overline V\cap G_n[x]$ meeting the boundary of $V$ and containing $x$. The sets

$$
L_n=\overline{\bigcup_{k\ge n}C_k}
$$

are nested compact connected sets, since the paths share $x$. Their intersection is a continuum containing $x$ and meeting the boundary, hence nondegenerate, and lies in $\bigcap_n\overline{G_n[x]}$. Yet the latter intersection has empty interior. On any nonempty open set in it disjoint from $x$, each $G_n[x]$ would be open dense, contradicting the Baire theorem for locally compact Hausdorff spaces. Such an open set would exist if the intersection had interior, since $x$ belongs to a nondegenerate continuum and is not isolated. We can choose $\overline V$ inside a chart at $x$. In dimensions zero and one no such nondegenerate continuum with empty interior exists, proving the claimed special case.

The obstruction to extending this argument is genuine for a given sequence. Even on the Euclidean plane, consider

$$
G_n=\{(p,q):\|q-p\|<1/n\}\ \cup\
 \{(p,q):0<|(q-p)_2|<1/n\}.
$$

These open relations decrease to the diagonal. At any point, horizontal segments through it are contained in the closures of all sections at that point. Moreover straight segments of small nonzero slope and vertical displacement less than $1/n$ have their entire square in $G_n$, and compactness of the square allows a thin open convex tube around each such segment with the same property. So these stars need not shrink. The plane of course admits other covers that work. What remains is to produce suitable covers from normality and the ordinary diagonal in higher dimensions, or construct a space in which no choice works.

## Closed discrete subspaces and stars

I have restrictions on possible examples, but no resolution.

Singletons are closed. Given two different points, a chart around the first either misses the second or can be shrunk to miss it. Thus normality makes the space Hausdorff. Components are open by local connectedness, and if each component is submetrizable then so is their sum (use metrics bounded by one on the targets and distance two between different targets). So a counterexample can be taken connected.

Write the diagonal as the intersection of decreasing open sets $G_n$. Take a cover $\mathcal U_n$ by connected open chart neighborhoods $U$ with $U\times U\subset G_n$, refining the preceding cover. Write $S_n(x)$ for the union of the members containing $x$, and let

$$
E=\{x:\overline{S_n(x)}\text{ is noncompact for every }n\}.
$$

**First restriction.** If every closed discrete subset of $X$ is countable and $E$ is contained in a Lindelöf subspace, then $X$ is metrizable.

Among points with $\overline{S_n(x)}$ compact choose a maximal set $D_n$ no two members of which are in the same member of $\mathcal U_n$. This exists by the union-of-chains argument. The entire cover witnesses that $D_n$ is closed discrete, using the closedness of singletons. Maximality gives

$$
X\setminus E\subseteq\bigcup_n\bigcup_{d\in D_n}\overline{S_n(d)}.
$$

Consequently $X$ is Lindelöf, so it has a countable chart cover and is second countable. The conclusion follows by regularity.

At **each** $x\in E$, for any compact coordinate ball $K$ about $x$ (a half-ball at a boundary point), the set

$$
K\cap\bigcap_n\overline{S_n(x)}
$$

contains a continuum from $x$ to the boundary of $K$ in $X$. Each star is open and path connected, since it is a union of open connected subsets of a locally path connected space, all through $x$. Follow a path to a point outside $K$ until its first hit of the boundary. The component of $x$ in $K\cap S_n(x)$ therefore meets that boundary. The closures of these components form a decreasing family of compact connected sets, so their intersection is connected and still meets the boundary.

In particular, if the diagonal can be written as $\bigcap_n\overline{G_n}$ for open neighborhoods $G_n$ of it, $E$ is empty, since $\{x\}\times\overline{S_n(x)}\subseteq\overline{G_n}$. This covers submetrizable spaces by taking inverse images of metric entourages. Thus for a space of countable extent as in the question, submetrizability, metrizability and having such a regular diagonal are equivalent. Any counterexample of countable extent must exhibit the continua above on a set that cannot even be covered by countably many charts, for every choice of these covers.

**Application to separable spaces.** Under $2^{\aleph_0}<2^{\aleph_1}$, a separable normal space as here has countable extent. Otherwise take a closed discrete set of size $\aleph_1$. Each of its subsets and the complement in the discrete set can be separated by a continuous real function taking values zero and one on the two parts. The functions are determined by their restrictions to a countable dense set, yielding a contradiction. Hence the preceding obstruction applies in particular to separable candidates under that inequality.

**A different restriction in ZFC.** A normal space here which is the union of countably many closed separable metrizable subspaces $F_i$ is submetrizable. For each $i$ extend the coordinates of an embedding of $F_i$ into the Hilbert cube to $X$ by Tietze. For each $i,j$ also extend a function on $F_i$ with zero set $F_i\cap F_j$ by zero on $F_j$ and then by Tietze to $X$. Such a function is obtained by bounded distance to the intersection, or the constant one for an empty intersection. The pasting step works because both pieces are closed. Points in the same piece are separated by the embedding coordinates. For $x\in F_i, y\in F_j$ with $x\notin F_j$ the additional function separates them. The combined countable family gives the required injection. In particular a Lindelöf open core with a closed separable metrizable remainder cannot work, since the open core is a countable union of compact chart pieces.

**Gap.** The diagonal in the question only controls the stars themselves. Even on the ordinary plane, take at the origin the open sector $0<\theta<1/n$ in polar coordinates together with the open ball of radius $1/n$ about the origin, as a single member. Complete the cover at each stage with small open balls of diameter less than $1/n$ away from the origin, refining earlier covers. These covers are nested by refinement, and the unions of the member squares have intersection the diagonal since the exceptional members decrease to the singleton origin. Yet the closures of the origin's stars all contain the positive horizontal ray.

The plane admits much better covers. What I cannot show is that normality always permits a suitable change of covers or other construction of a metric injection. Nor have I constructed a normal manifold on which every such attempt must fail.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
