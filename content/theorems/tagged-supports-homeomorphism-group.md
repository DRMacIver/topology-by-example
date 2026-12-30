---
name: A punctured tagged ccc complex on an infinite set $E$ has exactly $2^{|E|}$ homeomorphisms
kind: general
concerns: {properties: [countable-homeomorphism-group, torsion-homeomorphism-group, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.homeomorphisms
---
## Statement

Start with a [ccc complex](punctured-ccc-complex-extent.md) on an infinite
set $E$. Its [punctured tagged space](tagged-supports-aperiodic.md) has
exactly $2^{|E|}$ homeomorphisms onto itself.

## Proof

For each subset $A\subseteq E$, apply the
[aperiodic row transformation](tagged-supports-aperiodic.md) on the
rows in $A$ only. Two different choices act differently on the singleton
support at tag zero of any row where they differ.

Conversely, finite nonempty admissible supports are dense. In a basic
neighbourhood, restrict a given point to the tested coordinates plus
one coordinate in its support. These finite supports form a set $D$ of
size at most $|E|$. By continuity and Hausdorffness a homeomorphism is
determined by its values on $D$. Recording the bits of those values
uses at most $|D|\cdot|E|\cdot\aleph_0\le |E|$ bits. $\blacksquare$
