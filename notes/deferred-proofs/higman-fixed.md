# Fixed points for forty contractions of a Higman diagram

The [finite spaces study](../finite-spaces-study/pending-pool-resolution.md)
records two exact 296-point orders, identified by the initial strings
816a and 02d of their canonical identifiers. The order tables in
[Named816a](../../lean/TopologyByExample/Theorems/HigmanCores/Named816a.lean)
and [Named02d](../../lean/TopologyByExample/Theorems/HigmanCores/Named02d.lean)
give explicit order isomorphisms with contractions 11 and 28.
There are forty choices of edge on the four crowns in the first
wing. One proof works for every choice. A contraction here is a
quotient of the order and need not preserve homotopy type. No identification of the
five unnamed historical codes is assumed.

## One set of image constraints

Start from the 298-point order B. For each of the forty edges
add a new minimum below that edge and its endpoints, obtaining
an ambient order W. For choice i keep only the corresponding
new minimum and remove the triple it replaces. Every point x
of B has a greatest retained point q(x) below it. The map q
preserves order and is onto the contracted order.

If f is a fixed-point-free monotone map on the contraction,
g = f ∘ q takes each x to a point incomparable with x.
Indeed g(x) ≤ x implies g(x) ≤ q(x), while x ≤ g(x)
implies q(x) ≤ g(x). Either comparison would give a fixed
point by iterating f in the finite order.

Group targets in W into 125 classes, retaining the attaching
loops individually. Keep all projected comparisons and allow
each input every class of a possible incomparable image.
A common sequence of arc restrictions followed by two cases
according to the image of vertex 268 of B gives a dichotomy.
For at least one wing, g takes the wing into its retraction
region and takes the four attaching vertices into the smaller
region consisting of the wing and its attaching circle.
The finite checks of these implications use kernel reduction.

## Projecting back to a wing

Within the contraction the same bounds hold for f. Project
the retraction region onto this wing. The projection fixes the
wing, sends other points to attaching vertices, and sends each
point of the smaller region to a point above or equal to it.
The composite on the wing has a fixed point x by one of the
eleven [wing results](../../lean/TopologyByExample/Theorems/HigmanCores/WingFixed.lean).
If f(x) lies in the wing it equals x. Otherwise x is an
attaching vertex, so f(x) lies in the smaller region and
f(x) ≤ x. Both cases contradict the assumption on f.

Continuous self-maps for the upper set topology are precisely
monotone endomaps. This also gives the topological fixed-point
property.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
