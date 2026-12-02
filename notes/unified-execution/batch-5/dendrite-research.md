# T10: hereditary unicoherence and monotone inverse limits

Status: full standard-definition monotone dendrite inverse-limit theorem proved;
reader pages and focused handback checks finishing, 1 December 2026.
Ownership: `lean/TopologyByExample/Wip/A3Dendrite*.lean` and this staged directory.
The completed T09 Peano parcel is canonical and reused directly.

## Required source scope

Nadler10.1,10.5–10.10 pp165–170 and10.34–10.36 pp180–181 were read directly,
as were8.46–8.47 p137. The standard definition of a dendrite is a Peano
continuum containing no simple closed curve. Theorem10.36 explicitly permits
monotone bonding maps that are not onto. Both details remain obligations.

Hereditary unicoherence is a useful internal interface: intersections of compact
connected subsets are connected. It is not silently substituted for the standard
dendrite hypothesis. Both directions are now proved. The source's10.35 characterization is
implemented by actual arc excursion, circle-gluing, uniqueness and connected
subset containment proofs; it is not supplied solely by a reference.

## Generic inverse-limit route

Restrict an inverse sequence to compact compatible coordinate subsets. Its
limit embeds into the original limit with range determined by those coordinate
conditions. Compact projection determination then identifies intersections of
subcontinua with the inverse limit of their coordinate-image intersections.
This proves preservation of hereditary unicoherence without onto bonding maps.

For a closed map with connected fibres, connected subsets of its range have
connected preimages. This yields connected projection fibres for onto monotone inverse
sequences. Connected coordinate neighbourhoods pull back to connected open sets,
and compact coordinate determination gives a single-coordinate neighbourhood
inside every prescribed neighbourhood.
Thus onto monotone inverse limits of Peano continua are locally connected.

For dendrites with non-onto bonds, pass to the actual compact connected coordinate
images. A subcontinuum of a locally connected hereditarily unicoherent continuum
is locally connected: intersect it with closures of sufficiently small connected
ambient neighbourhoods. The restrictions of bonding fibres remain connected by
hereditary unicoherence. This recovers the full non-onto inverse-limit statement
with the standard dendrite/HUC compatibility proved.

## No-circle compatibility route

A Peano continuum is locally path connected and arc connected by the completed
T09 results. Two distinct arcs with the same endpoints yield a simple closed
curve: an excursion of one arc outside the other has two boundary endpoints,
and the corresponding subarc of the other meets that excursion only at those
endpoints. The checked closed-interval gap geometry from T09 supports this
selection. A pair of arcs meeting only at distinct endpoints can be parametrized
by the circle using the interval-endpoint quotient.

Consequently no-circle gives uniqueness of arcs. Any internal point of an arc
then separates its endpoints in the ambient space; otherwise an open component
of its complement supplies an arc avoiding that point. Connected subsets must
contain the unique arc between any two of their points. Intersections of
connected subsets are therefore connected, yielding hereditary unicoherence.
All these steps are proved in the eight A3Dendrite modules. In particular
the standard dendrite definition includes nonemptiness, compactness,
metrizability, connectedness, local connectedness and no simple closed curve;
hereditary unicoherence is not an assumed structure field.

## Later obligations

Nadler12.18–12.20 pp243–248 were read directly. Arc-like inverse-limit
representation needs the actual approximate-commuting epsilon-map recursion.
Planarity separately needs the embedding construction of2.34–2.36 pp32–33;
2.35–2.36 have been read, including the flat-embedding approximation mechanism.
The source explicitly rejects a different purported general embedding argument.
Those representation/planarity results, S23, S24 and Miller remain queued.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
