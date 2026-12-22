---
value: true
status: lean
lean: TopologyByExample.PeriodicDouble.aspherical
---
The [four-block complex](../higman-four-block-complex/aspherical.md) is
aspherical, and so is each block in it. Comparing a finite order with
its order complex shows that $Q$ and $P$ are aspherical. The line $K$ is
[contractible](../khalimsky-line/contractible.md), so $Q\times K$ is aspherical. The projection $T\to P$ is a
[covering map](results/fundamental-group.md), so $T$ is aspherical too.

By the [amalgam](results/fundamental-group.md), $D$ is the union of two open
sets $A_0,A_1$, homotopy equivalent to $Q\times K$, with intersection $T$. The
inclusions of $T$ induce injections on fundamental groups. In the universal cover $E$ of $D$,
each component of the preimage of $A_0$, $A_1$ or $T$ is therefore a universal cover of
that set. Its homotopy groups vanish, and so does its reduced integral homology.
The components over $A_0$ and $A_1$ are the vertices, and those over $T$ the
edges, of a graph. This is the Bass–Serre tree of the amalgam. The Mayer–Vietoris sequence for $E$
now shows that its reduced integral homology vanishes. Since $E$ is simply connected, Hurewicz's theorem
shows that all its homotopy groups vanish, and hence the higher homotopy
groups of $D$ vanish. $\blacksquare$
