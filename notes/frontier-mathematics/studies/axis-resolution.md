# Replacing points of an axis by intervals

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Conditional construction under CH.** This is an informal note.

**Required**  [Continuum](../../../content/properties/continuum-space.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Locally simply connected](../../../content/properties/locally-simply-connected.md)

**Excluded**  [Locally second countable](../../../content/properties/locally-second-countable.md)

## Review of the argument

The oscillation requirements force many fibres above a perfect projection into the compact set being projected. A metrizable loop image can then meet only countably many exceptional fibres. The clipped ratio and the countable-coordinate obstruction have been checked informally. The main point still to check is simultaneous continuity of the homotopy that uses larger and larger finite sets of cutoffs. CH is used to leave only countably many earlier perfect sets at each stage.

## Working argument

I obtain **existence under the continuum hypothesis**. I have not settled unconditional existence.

Write $I=[0,1]$. Under CH enumerate the nonempty perfect subsets of $I$ as $(P_\alpha)_{\alpha<\omega_1}$, and enumerate $I$ without repetitions as $(x_\alpha)_{\alpha<\omega_1}$. For each $x=x_\alpha$, choose a continuous

$$
h_x:I\setminus\{x\}\longrightarrow [-1,1]
$$

with every value in $[-1,1]$ a cluster value at $x$ along each $P_\beta$ with $\beta\le\alpha$ and $x\in P_\beta$. Schedule each of the countably many requirements (one such perfect set and one rational value in the interval) infinitely often. Choose points in the prescribed sets at positive distances from $x$ decreasing to zero, prescribe the scheduled values there and interpolate linearly on each side of $x$, extending constantly beyond the prescribed points. Empty sides allow arbitrary constant values. Thus for each perfect set the cluster condition fails at most countably often on that set.

Take $B=I\times[-1,1]\times I$, with coordinates $(t,u,v)$, and put $p_x=(x,0,0)$. Let $C$ clip a real number into $[-1,1]$. Put $g_x(t)=|t-x|h_x(t)$, extended by zero at $x$. On $B\setminus\{p_x\}$ define

$$
f_x(t,u,v)= C\left(\frac{u+g_x(t)}{|t-x|+v}\right),
$$

using the sign of $u$ at zero denominator. This is continuous on its domain.

Let $X\subset B\times[-1,1]^I$ consist of all $(b,z)$ such that $z_x=f_x(b)$ whenever $b\ne p_x$. Each constraint is closed, so $X$ is compact Hausdorff. The projection $\pi$ onto $B$ has connected fibers, points except for the intervals over $p_x$. Thus $X$ is connected, since a separation would project to disjoint nonempty closed sets covering $B$. It has no countable base. Indeed, if it did, the open complement of the diagonal in $X^2$ would be Lindelöf, so countably many coordinates including the box coordinates would separate points. Every interval fiber needs its own coordinate. By compactness local second countability would imply second countability.

Off the exceptional fibers the projection is a homeomorphism onto the complement of the axis. For a subspace $A$ of the union of the exceptional fibers, let $S\subset I$ be the set of its axis parameters. Take points of $A$ over a countable dense subset of $S$. If $S$ is uncountable, its condensation points in $I$ form a perfect set $P$ with $S\setminus P$ countable, by second countability. For all but countably many $x\in S$, the chosen points accumulate at every point of the fiber over $p_x$. Indeed a neighborhood there need only restrict the box coordinates and $z_x$, all other coordinates being continuous functions of the box near $p_x$. The cluster condition on $P$, continuity of $h_x$ off $x$, and density of the chosen parameters in $\overline S\supset P$ give the assertion since $f_x(p_t)=h_x(t)$ for $t\ne x$. Add countable dense subsets of the portions of $A$ in the remaining countably many fibers. This also works directly for countable $S$, proving hereditary separability.

Every compact metrizable $K\subset X$ meets only countably many exceptional fibers. Otherwise the parameters of those fibers form an uncountable closed subset of $I$, containing a perfect set $P$. The same cluster argument, using points of $K$ above $P$, puts uncountably many entire interval fibers in $K$, contradicting the countable coordinate argument above.

Near the fiber at $x$ use basic neighborhoods

$$
U=\{ |t-x|<r,\quad |u+g_x(t)|<3r,\quad v<r,\quad z_x\in J\},
$$

where $0<r<1/4$ and $J$ is a relatively open interval in $[-1,1]$. These suffice by the continuity of all other coordinates there. The portion with $v>0$ is contractible. In the coordinates $t,w=u+g_x(t),v$ the bound on $u$ is automatic, and for fixed $t,v$ the allowed $w$'s form an interval containing $c(|t-x|+v)$ for fixed $c\in J$. Interpolate onto that graph and contract its rectangular parameter domain.

Any compact metrizable $K\subset U$ can be homotoped inside $U$ into that portion. Exhaust the exceptional parameters met by $K$ by increasing finite sets $F_n$. Choose positive $r_n\downarrow0$ so the intervals of radius $2r_n$ around $F_n$ are disjoint. Choose continuous $a_n:K\to[-1,1]$ agreeing with $z_y$ whenever $y\in F_n$ and $|t-y|\le r_n$, using linear cutoffs to zero at distance $2r_n$. Choose $\delta_n\downarrow0$ strictly decreasing and positive with $\delta_n<r_{n+1}/n$. For $\delta\in[\delta_{n+1},\delta_n]$ interpolate linearly between $a_{n+1}$ and $a_n$ to get $a_\delta$. Send a point to the unique lift of

$$
(t,C(u+\delta a_\delta),\min(1,v+\delta)).
$$

At zero use the identity. Continuity there needs checking only for coordinate $y$ at a point over $p_y$. Near that point the box truncations are inactive. For large $n$, if $|t-y|\le r_{n+1}$, the new coordinate is exactly $z_y$, since adding $\delta z_y$ to the numerator and $\delta$ to the denominator preserves the clipped ratio, including the zero-denominator convention. Otherwise its change is at most $2\delta/r_{n+1}$, by comparison with the same update using $z_y$ in place of $a_\delta$. This tends uniformly to zero. Compactness now keeps the homotopy in $U$ for sufficiently small positive times.

Apply this to singletons for path connectedness and to loop images for simple connectedness, since continuous Hausdorff images of compact metric spaces are compact metrizable. Away from the axis ordinary box neighborhoods suffice. This proves all four requirements conditionally.

The outstanding issue is removing CH. The recursion uses countability of all earlier perfect-set requirements at each stage. I do not have a replacement for this step in ZFC or a proof of independence.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
