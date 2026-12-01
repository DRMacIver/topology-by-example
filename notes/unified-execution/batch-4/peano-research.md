# A3 T09: Peano continua and interval surjections

Status: complete construction and characterization implemented, 1 December 2026;
worker assertion/lint finishing checks and independent review are pending. Ownership is
`lean/TopologyByExample/Wip/A3Peano*.lean` and `staging/theory/a3-peano/`.
The completed S21/S22 parcel is frozen and independently reviewed.

## Source and exact objective

Nadler 8.11–8.18, pp. 125–128, were read directly. The existence of an
interval surjection is Theorem 8.14; 8.18 is the characterization. The required
8.23 and 8.25 arc/local-arc consequences will specialize the existing checked
PathToArc and CompleteLocallyConnected theory rather than repeat their proofs.
Sections 8.23–8.25 were checked in full, including the source's warning about
flawed older arc-connectedness arguments. Sections 7.5–7.7, pp. 105–107,
were also directly checked for the Cantor-set surjection ingredient.

The complete proved statement is that a Hausdorff space is a continuous
image of the unit interval exactly when it is nonempty, compact, metrizable,
connected and locally connected. Degenerate continua are included. The final declaration records nonemptiness explicitly and includes both
nondegenerate and singleton cases; the empty space is not an interval image.

## Proof route

Use the pinned Hausdorff–Alexandroff theorem to obtain an actual continuous
surjection from Cantor space onto the compact metric target. Transport it to
the ternary Cantor subset of the interval. Extend across its complementary
intervals by actual paths. Compact local path connectedness gives uniform
small-path control, and the existing complete/local-connectedness theorem
supplies local path connectedness for the target.

The extension has two separately proved ingredients: a choice of joining
paths whose diameters tend uniformly to zero as the endpoints approach each
other; and the closed-subset gap geometry that proves the interpolated map is
continuous, including at endpoints and accumulation points of gaps. Small gaps
are handled uniformly. Near a point of the closed set, all sufficiently long
gaps on either side coincide if they approach that point, so at most one path
per side needs a separate endpoint-continuity argument. No extension or
surjection theorem is assumed as constructor data.

The necessity direction uses compactness/connectedness of the interval image,
Hausdorff compact-image metrizability, and the checked quotient theorem for
local connectedness. The final module directly uses the existing quotient local-connectedness
theorem and HausdorffPathImage.secondCountable_of_compact_surjection; it has
no import dependency on the S21/S22 worker modules.

T10, S23, S24 and Miller remain queued with their full construction obligations.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
