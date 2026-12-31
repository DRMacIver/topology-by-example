# A Boolean group with closed $G_\delta$ points

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Conditional construction and a weaker ZFC example.** This is an informal note.

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Baire](../../../content/properties/baire.md) · [Perfectly normal T₁](../../../content/properties/perfectly-normal-t1.md)

**Excluded**  [Sequential](../../../content/properties/sequential.md)

## Review of the argument

The two constructions use different requirements on the rows of a binary matrix. In ZFC one can meet countably supported dense sets inside prescribed cylinders and then add columns that prevent convergence of sequences of distinct elements. This gives closed $G_\delta$ singletons. Perfect normality needs a further argument.

Under CH, choose each row to avoid the earlier nowhere dense sets even after translations by earlier finite sums. Countably many basic cylinders dense in an open set leave a nowhere dense remainder. The proposed subgroup is designed to meet such a remainder in only countably many points. The second argument also explains a failure of a direct construction using an ideal.

## The construction in ZFC

I obtain a Baire nonsequential Hausdorff group with every singleton a closed $G_\delta$. I have not established perfect normality.

Write $I$ for a set of size $\mathfrak c$ containing $\omega$, and work in the Boolean product group $2^I$. Index rows $r_\alpha$ by all requests $(J,D)$ where $\omega\subseteq J\subseteq I$ is countable and $D$ is a dense $G_\delta$ in $2^J$. There are continuum many requests. For each in turn, in a well-order of type $\mathfrak c$, prescribe $r_\alpha|J$ in $D$ with its restriction to $\omega$ outside the linear span over $\mathbb F_2$ of all earlier restrictions to $\omega$. This is possible because $D$ projects onto continuum many points of $2^\omega$. Indeed one can build a binary tree of nonempty cylinders in $2^J$, splitting on a fresh coordinate in $\omega$ at each node and shrinking both children inside the next dense open set defining $D$. Compactness gives a point along each branch, and the forbidden span has size less than continuum.

Next enumerate every binary assignment on every countable subset of rows, again in order type $\mathfrak c$. Realize each assignment on a fresh column of $I$ outside the union of the prescribed coordinate sets $J$ for these rows. This excludes fewer than continuum many columns at each step. Fill remaining entries with zeros.

Let $G$ be the span of the rows, with the subspace topology. It is Hausdorff, and projection onto $2^\omega$ is injective by independence, giving closed $G_\delta$ singletons. Every countably supported dense $G_\delta$ of the ambient product meets $G$ by construction, even inside any given nonempty basic cylinder: to see this last assertion, use a translate by an element of $G$ if $G$ is dense. For clarity, density follows separately because each nonzero finite linear combination of column evaluations must be nonzero on some row. Otherwise all rows would belong to its kernel, which is clopen, so the dense $G_\delta$ requests alone do not directly imply this. One can ensure both density and the stronger hitting assertion by including from the outset requests $(J,D,B)$ with $B$ any nonempty basic cylinder of $2^J$, requiring $r_\alpha|J\in D\cap B$. The same splitting proof starts inside $B$. Use this strengthened construction.

For dense open subsets $U_n$ of $G$, write $U_n=G\cap V_n$ with $V_n$ ambient open. Density of $G$ makes $V_n$ dense. Each $V_n$ contains a dense union of countably many basic cylinders by taking a maximal disjoint family inside it (the product probability measure makes every disjoint family of nonempty cylinders countable). Together these cylinders depend on countably many coordinates, so the strengthened requests show that $\bigcap_n U_n$ meets every nonempty relatively open set. Thus $G$ is Baire.

No sequence of distinct group elements converges. After translating a proposed limit to zero, extract a linearly independent subsequence by finiteness of finite spans. On the countably many rows involved choose a linear functional taking value one on this subsequence, by extension from its span. Its values on the rows are realized on a single column, contradicting convergence. Thus all convergent sequences are eventually constant. Since $G$ is dense in a product without isolated points, it is nondiscrete and hence nonsequential.

The missing step is to make all closed sets $G_\delta$ and obtain normality. The countably many separating coordinates control points only.

## The construction under CH

**Conditional existence.** Assuming the continuum hypothesis, there is such a group. The construction below establishes consistency of a positive answer relative to ZFC. I do not have an unconditional resolution.

Let $K=2^{\omega_1}$ be the product of two-element discrete groups, with addition modulo two. We will construct a dense subgroup $G$ of cardinality $\aleph_1$ such that

1. $G$ meets every closed nowhere dense subset of $K$ in at most countably many points.
2. No sequence of distinct points of $G$ converges.

First, here is why these suffice. For a dense open set $D$ of $G$, write $D=G\cap V$ with $V$ open in $K$. Density of $G$ implies $V$ is dense in $K$, so $G\setminus D$ is countable. Every nonempty open set in $G$ contains a coset of a subgroup of finite index, hence is uncountable. This proves the Baire property.

The cube has the countable chain condition. Indeed, in any uncountable family of basic cylinders the finite domains have an uncountable delta system, and two of the corresponding patterns agree on the common root. Consequently every open $V\subset K$ contains a countable union $W$ of clopen cylinders dense in $V$, by taking a maximal disjoint family of cylinders contained in $V$. Then $V\setminus W$ lies in the closed nowhere dense set $\overline W\setminus W$. Thus each open set in $G$ is a countable union of relatively clopen cylinders together with at most countably many points. In particular all open sets are $F_\sigma$, and they are Lindelöf since the same argument applied to the union of all basic cylinders refining any given relative open cover selects a countable subfamily dense in that union with countable remainder in $G$. More explicitly, one can take the maximal disjoint family from the cylinders refining the cover, because that family of candidates is closed under taking smaller cylinders. The regular Lindelöf space $G$ is normal and $T_1$, proving perfect normality with $T_1$.

The group is nondiscrete since its nonempty open sets are uncountable. By (2) and Hausdorffness all convergent sequences are eventually constant, so $G\setminus\{0\}$ is sequentially closed but not closed.

**Construction.** Every closed nowhere dense set of $K$ is contained in one determined by countably many coordinates. Apply the maximal disjoint family argument to its open complement and take the complement of the resulting dense union of cylinders. There are at most $(\aleph_1)^{\aleph_0}=\aleph_1$ such complements under CH. List these as $F_\xi$, $\xi<\omega_1$, and fix a countable determining set $S_\xi$ for each. Also list all basic nonempty cylinders $B_\xi$, and all sequences $q_\xi$ of distinct elements of the abstract Boolean vector space

$$
E=\bigoplus_{\eta<\omega_1}\mathbf F_2 e_\eta.
$$

The same cardinal bound applies to these lists.

We assign entries of a matrix of bits with rows indexed by generators $e_\eta$ and columns by coordinates of $K$. At the beginning of stage $\alpha<\omega_1$, the rows with indices below $\alpha$ are defined on a common countable set of columns, with no other entries prescribed. This invariant is preserved by unions at limits. Enlarge the column set to include $\alpha$, the domain of $B_\alpha$, and all $S_\xi$ for $\xi\le\alpha$. Fill the new columns in the old rows arbitrarily.

For each $\xi\le\alpha$ whose sequence $q_\xi$ is contained in the span $E_\alpha$ of rows below $\alpha$, add a separate fresh column on these old rows where the values of the sequence are not eventually constant. This is possible because a sequence of distinct vectors over a finite field has a linearly independent subsequence, obtained by repeatedly escaping the finite span of the vectors already selected. Prescribe alternating bits on this subsequence and extend linearly using a basis. The values of that functional on the old generators specify the column. There are only countably many columns needed at this stage. Every sequence on the list is eventually treated, since its countably many generator indices are bounded below $\omega_1$.

Let $C$ be the countable set of columns now in use and $T:E_\alpha\to 2^C$ the map specified by the old rows. The projection $P_\xi$ of $F_\xi$ to $2^C$ is closed nowhere dense for $\xi\le\alpha$, since $F_\xi$ is determined by coordinates in $C$ and the coordinate projection is open and onto. Choose the new row $r_\alpha\in 2^C$ satisfying the cylinder $B_\alpha$ and avoiding

$$
\bigcup_{\xi\le\alpha,\ v\in E_\alpha}(P_\xi+T(v)).
$$

Also exclude the countable set $T(E_\alpha)$, adding countably many fresh columns in advance if needed to make $C$ infinite. This choice is possible by the Baire theorem in the compact metrizable cube $2^C$. It completes the stage.

The resulting matrix defines an injective linear map $L:E\to K$, since the row with largest index in any nonzero finite sum was chosen outside the span of the earlier rows on the columns then assigned. Put $G=L(E)$. The cylinders $B_\alpha$ guarantee density. Any finite sum with largest index $\alpha\ge\xi$ avoids $F_\xi$ by the choice of $r_\alpha$, so $G\cap F_\xi\subseteq L(E_\xi)$, which is countable. This proves (1). Each sequence of distinct points of $G$ is the image of a listed sequence, and a single coordinate prevents convergence by construction. This proves (2).

**A restriction on a possible ZFC approach.** There is a natural way to obtain Baire groups with no nontrivial convergent sequences by putting on $2^\omega$ the group topology of agreement on a member of a proper ideal $\mathcal I$ containing the finite sets. Baireness follows by choosing nested basic cylinders successively inside prescribed dense open sets, whose compatible assignments always have a common extension. However, if $\mathcal I$ is tall, meaning that every infinite set contains an infinite member of $\mathcal I$, perfect normality fails.

Indeed, identify points with their supports. The set $U$ of infinite supports is open by tallness. Suppose $U=\bigcup_n H_n$ for closed sets $H_n$. For every finite support $s$ and $n$, choose $A_{s,n}\in\mathcal I$ so that agreement with $s$ on $A_{s,n}$ excludes $H_n$. Recursively choose increasing $b_j$ outside every $A_{s,n}$ with $s\subseteq\{b_i:i<j\}$ and $n\le j$. Only finitely many exclusions occur at each step. By tallness take an infinite $D\in\mathcal I$ contained in $\{b_j:j\in\omega\}$. For each $n$, the support $D$ agrees with its finite truncation $s=D\cap\{b_j:j<n\}$ on $A_{s,n}$, and hence misses $H_n$, a contradiction.

The outstanding issue in the positive construction is the use of CH to keep all predecessor stages countable, both for the Baire choice of the new row and for the countable exceptional sets in (1).

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
