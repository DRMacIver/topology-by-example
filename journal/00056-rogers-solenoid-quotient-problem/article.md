Every classical example of a cyclic, indecomposable, homogeneous one-dimensional metric continuum looks remarkably rigid: it is either a solenoid (an inverse limit of circles under nontrivial covering maps) or a solenoid of pseudo-arcs, obtained by replacing each point of a solenoid with a pseudo-arc in a continuous decomposition. In 1991, Paweł Krupski and James T. Rogers, Jr. proved that for *finitely cyclic* homogeneous curves—those expressible as inverse limits of finite graphs of bounded genus—this dichotomy is actually a theorem: every non-tree-like finitely cyclic homogeneous curve is either a solenoid or admits a continuous decomposition into mutually homeomorphic, tree-like homogeneous curves whose quotient is a solenoid.

Does the same dichotomy hold without the bounded-genus restriction? Rogers posed this question in several closely related forms across the continuum-theory problem literature. Two prominent formulations appear in Elliott Pearl's compilation *Problems from Topology Proceedings* (2003):

- **The cyclic dichotomy (J. T. Rogers, Jr.; W. Lewis, Problem 91, TBE-OP-0721):** Must every cyclic (admitting an essential, i.e. non-nullhomotopic, continuous map onto $S^1$), indecomposable, homogeneous one-dimensional metric continuum either be a solenoid or admit a continuous decomposition into tree-like homogeneous continua whose quotient space is a solenoid?
- **The non-tree-like formulation (J. T. Rogers, Jr.; Contributed Problem F21, TBE-OP-1225):** Must every indecomposable, homogeneous, non-tree-like metric curve that is not a solenoid admit a continuous decomposition into tree-like continua whose quotient is a solenoid?

Notice that the second formulation replaces the essential circle map with the weaker-looking condition of not being tree-like and drops the requirement that the fibers of the decomposition be homogeneous.

### The main result

In this companion paper to TBE-J-00009, we answer both TBE-OP-0721 and TBE-OP-1225 in the negative. Rather than relying on the geometric details of any particular curve, we isolate a clean, self-contained cohomological obstruction phrased entirely in terms of continuous maps into the unit circle $S^1$.

Call a topological space $X$ *circle-pair dependent* if for every pair of continuous maps $f, g : X \to S^1$, there exist integers $(a, b) \neq (0, 0)$ and a continuous real-valued function $F : X \to \mathbb{R}$ such that
$$e^{i F(x)} = f(x)^a g(x)^b \quad \text{for all } x \in X.$$
In first Čech cohomology $\check{H}^1(X; \mathbb{Z}) \cong [X, S^1]$, this simply says that the group $[X, S^1]$ has torsion-free rank at most one. Our main structural theorem shows that this rank-one condition is an absolute barrier to solenoid quotients with tree-like fibers:

> **Obstruction theorem.** If a compact Hausdorff space $X$ is *not* circle-pair dependent—that is, if $X$ admits two continuous maps $g_0, g_1 : X \to S^1$ satisfying no nontrivial integral relation modulo exponentials of continuous real functions—then:
> 1. $g_0$ is essential (not nullhomotopic), so $X$ is cyclic;
> 2. $X$ is not tree-like;
> 3. $X$ is not homeomorphic to any solenoid; and
> 4. $X$ admits no continuous, open, closed surjection onto a solenoid whose fibers are all tree-like continua.

In companion article TBE-J-00009, we constructed a one-dimensional, homogeneous, indecomposable metric continuum $X$ as the adjacency quotient of a pointed-cofinal tower of finite connected graph covers over a generic projective Fraïssé sequence of finite connected graphs, and proved that $X$ admits two such independent circle maps $g_0, g_1 : X \to S^1$ coming from two disjoint eight-cycles in a finite quotient graph. Feeding that space directly into the obstruction theorem settles both TBE-OP-0721 and TBE-OP-1225 in the negative.

### The three ingredients of the obstruction

The proof of the obstruction theorem avoids heavy algebraic-topology machinery and instead assembles three elementary, self-contained geometric arguments:

1. **Real lifts on tree-like continua.** Given a continuous map $f : K \to S^1$ on a tree-like continuum $K$, cover $K$ by small open sets on which $f$ admits local continuous real angles of oscillation less than $\pi/2$. Refine this cover to a finite open cover whose nerve is a tree with $m$ vertices and $m - 1$ edges. On every pairwise overlap, two local angles differ by a constant integer multiple of $2\pi$. Growing a spanning subtree one vertex at a time aligns the local angles across $m - 1$ edges; because the nerve has only $m - 1$ edges in total, every overlap is automatically aligned, yielding a global continuous lift $F : K \to \mathbb{R}$ with $e^{iF} = f$. In particular, no tree-like continuum can carry a circle map without a continuous real angle.
2. **Factoring circle maps through tree-like decompositions.** Suppose $\pi : X \to Y$ is a continuous, open, closed surjection from a compact Hausdorff space $X$ onto a Hausdorff space $Y$ with tree-like fibers. For each fiber $\pi^{-1}(y)$, extend its real lift of $f : X \to S^1$ to all of $X$ by Tietze's extension theorem and correct it by the principal argument on an open neighborhood where the ratio avoids $-1$. Subtracting the fiberwise minimum normalizes each local lift canonically: closedness of $\pi$ gives lower semicontinuity of the fiberwise minimum, openness of $\pi$ gives upper semicontinuity, and connectedness of the fibers forces any two normalized local lifts to agree wherever their domains overlap. They therefore glue into a global continuous function $F : X \to \mathbb{R}$ and a continuous quotient map $g : Y \to S^1$ with $f = (g \circ \pi) \cdot e^{iF}$.
3. **Rank-one dependence on every solenoid.** On a solenoid $\Sigma_{\mathbf{m}} = \varprojlim (S^1, z \mapsto z^{m_k})$, compactness forces any two continuous circle maps $f, g : \Sigma_{\mathbf{m}} \to S^1$ to have oscillation strictly less than $\pi/4$ along the fibers of some common finite coordinate projection $j(x) = x_n$. Lifting $f$ and $g$ along a continuous real path $s : \mathbb{R} \to \Sigma_{\mathbf{m}}$ that winds at unit speed in the $n$-th coordinate, and correcting by the small fiberwise argument, expresses $f$ and $g$ modulo continuous real angles as integer powers $j^p$ and $j^r$ of the single coordinate $j$. Eliminating $j$ produces a nontrivial integral relation $f^a g^b = e^{iF}$ on $\Sigma_{\mathbf{m}}$. Pulling this relation back along $\pi$ transfers circle-pair dependence to $X$, contradicting the existence of $g_0$ and $g_1$.

Viewed alongside the Krupski–Rogers theorem, this clarifies the exact boundary of Rogers's solenoid-decomposition phenomenon: bounded-genus (finitely cyclic) homogeneous curves have rank-one circle-map groups and therefore decompose over solenoids, whereas unbounded-genus homogeneous indecomposable curves can carry at least two independent circle classes and escape the solenoid-quotient dichotomy altogether.

### Open questions

The circle-pair obstruction raises a natural converse question: must every cyclic homogeneous indecomposable metric curve that is circle-pair dependent ($\operatorname{rank}[X, S^1] = 1$) either be a solenoid or decompose continuously over a solenoid with tree-like homogeneous fibers (TBE-OP-11257)? Determining which ranks of $[X, S^1] \cong \check{H}^1(X; \mathbb{Z})$ occur among homogeneous indecomposable metric curves also remains open.
