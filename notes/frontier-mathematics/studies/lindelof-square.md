# Controlling the diagonal in a Lindelöf square

[Longer arguments](README.md) · [Earlier notes on E007](../arguments/disconnection.md#e007)

**Conditional on CH.** The exceptional sets consist of the diagonal together with the early rows and columns.

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal](../../../content/properties/completely-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Lindelöf square](../../../content/properties/lindelof-square.md)

**Excluded**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

## Review of the argument

The CH recursion handles pairs of distinct points chosen after a given nowhere dense set enters the enumeration. The diagonal and the earlier rows and columns are exactly the exceptional sets needed for the square argument. This looks consistent with the stated definitions.

## Working argument

#### Conditional affirmative answer

Assuming the continuum hypothesis there is such a space. In fact its square is hereditarily Lindelöf. This rules out a ZFC nonexistence proof if ZFC is consistent. I have no unconditional resolution.

Let $C=2^{\mathbb N}$ with its ordinary Cantor topology. First construct an uncountable $S\subseteq C$ meeting each closed nowhere dense subset in a countable set and having the following stronger property. For every closed nowhere dense $H\subseteq C^2$, some countable $T\subseteq S$ satisfies
$$
 H\cap S^2\subseteq (T\times S)\cup(S\times T)\cup\Delta_S.
$$

Under CH enumerate the closed nowhere dense subsets of $C$ and of $C^2$ as $F_\xi$ and $H_\xi$, respectively, for $\xi<\omega_1$. These enumerations exist by second countability. For each $H_\xi$ there is a meager set $E_\xi$ such that both sections through every $x\notin E_\xi$ are nowhere dense. Indeed for each nonempty basic clopen $B$, the set of $x$ with $\{x\}\times B\subseteq H_\xi$ is closed with empty interior, and likewise for the transposed condition. Take their countable union.

At stage $\alpha<\omega_1$ choose $s_\alpha$ distinct from earlier points, avoiding all $F_\xi,E_\xi$ for $\xi\le\alpha$ and both sections of $H_\xi$ through $s_\beta$ for $\xi\le\beta<\alpha$. The restrictions exclude only a meager set, so Baire's theorem applies. The resulting $S=\{s_\alpha:\alpha<\omega_1\}$ has the desired properties, taking $T=\{s_\beta:\beta<\xi\}$ for $H_\xi$. In fact the construction can meet every basic clopen uncountably often by prescribing one at each stage, each repeated uncountably often. Make this choice so that $S$ is dense.

For each $s\in S$ choose an ultrafilter $p_s$ on the Boolean algebra of regular open subsets of $C$ containing every ordinary clopen neighborhood of $s$. These neighborhoods generate a proper filter. For regular open $U$ set
$$
 U^*=\{s\in S: U\in p_s\}.
$$
These sets form a clopen base for a topology on $S$, since meet is intersection and Boolean complementation takes $U$ to $C\setminus\overline U$. Moreover
$$
 S\cap U\subseteq U^*\subseteq S\cap\overline U
$$
by the ordinary clopen neighborhood condition. Write $X$ for this space. Its topology refines the ordinary subspace topology, so it is Hausdorff with $G_\delta$ points.

In fact $X$ is extremally disconnected. For $W=\bigcup_i U_i^*$ put $O=\bigcup_i U_i$ and $V=\operatorname{int}\overline O$ in $C$. Then $V^*$ is clopen and contains $W$. Any basic neighborhood $B^*$ of a point in $V^*$ has $B\cap V\ne\varnothing$ by the filter property. Thus $B\cap O$ is nonempty open and meets $S$, proving that $B^*$ meets $W$. Consequently $\overline W^X=V^*$, which proves basic disconnectedness too.

To see hereditary Lindelöfness, take any family of basic opens $U_i^*$. Countably many ordinary $U_i$ cover $O=\bigcup_i U_i$ by second countability. The corresponding basic opens cover $S\cap O$ and the remaining points of the original union lie on the boundary of $O$, a closed nowhere dense set. Only countably many points remain, so countably many more members suffice. This countable subfamily property for arbitrary unions of basic opens implies hereditary Lindelöfness by refining covers of any subspace. The clopen base gives regularity, inherited by subspaces. Each regular Lindelöf subspace is normal, giving complete normality.

The same argument applies in the square, taking arbitrary basic rectangles $U_i^*\times V_i^*$ and first covering the ordinary union $O=\bigcup_i U_i\times V_i$ by countably many ordinary rectangles from the family. Every point of the refined union outside $O$ belongs to the ordinary boundary of $O$, since $\overline{U_i\times V_i}=\overline U_i\times\overline V_i$. By the stronger property of $S$, the residual set is contained in the diagonal and countably many rows and columns. Each is homeomorphic to $X$, so each intersection with the residual set is Lindelöf. Countably many more members therefore suffice.

Finally a countable ordinary dense subset $D$ of $S$ meets every nonempty $U^*$ since $S\cap U$ is nonempty for nonempty regular open $U$, by density of $S$ in $C$. Thus $D$ is dense in $X$ and is not closed since $|X|=\aleph_1$. This verifies both negative requirements.

The set-theoretic obstacle is already present in the one-dimensional step. If every set of reals of size $\aleph_1$ is meager, no $S$ as above exists, since a countable union of closed nowhere dense sets would cover its first $\aleph_1$ points. That obstruction pertains to this construction only.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
