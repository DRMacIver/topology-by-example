# Products, implications and the remaining ambient profiles

The starting point is the projection at `cb51b679da` onto all 273 counted
properties. The pilot gives 343,022,031,909,038,842 candidate assignments
after imposing [the ambient conditions](ambient.txt). The first 24 signs imply the other 97. This
number includes any existing witnesses. The complete unconditional and
conditional witness inventory across the project bounds the possible error
in treating every candidate as missing. Count every newly impossible
assignment once, irrespective of how many arguments rule it out.

The first targets are checked restrictions with a large effect after
conditioning on that region. Probes use a fixed sample for ranking and
exact projected counts for verification. A single witness for a partial
assignment gives no evidence for all its full extensions.

## Mathematical parcels

* The coordinator checks products and indiscrete doubling, derives
  obstructions from the available operator laws, and examines separation,
  convergence and specialisation. The coordinator owns all counting,
  integration, study and catalogue checks.
* The actions parcel examines the relations among orbits, homeomorphism
  groups and fixed points. Its results need checked topological proofs
  and statements in terms of the existing properties.
* The paths parcel examines local homotopy, paths, homology and dimension.
  The goal is unconditional implications for arbitrary spaces, with all
  required separation conditions stated.
* The covering parcel examines selection principles and refinements of
  open covers, including the non-Hausdorff setting.

A candidate restriction enters the calculation only after its hypotheses
and conclusion have been checked. Each mathematical parcel supplies
independent modules and proposed catalogue entries. The pilot's results
about preservation by operators are separate from the count of exclusions.

## Replaying the pilot

~~~sh
uv run python notes/ambient-products/replay.py --output work/ambient-replay
~~~

The first table, *leaves.csv*, gives 36 disjoint partial assignments
with unconditional witnesses. A question mark leaves a property open.
The script blocks all 36 and checks unsatisfiability under the 24
hypotheses. It checks that those hypotheses imply all 121 signs and
verifies every witness by evaluation and the sparse study recipe checker.

In *effects.csv* each pair gives an input bit followed by an output bit.
The theory rules out every missing pair. A remaining pair may still be
impossible. All four operations retain the 121 signs. Write $H$ for
the product of the Hewitt telophase and a circle.

* For the indiscrete double, 112 of the 152 varying properties retain
  both truth values. The output has countable extent, is collectionwise
  Hausdorff and is limit point compact.
* For $H\times Y$ it suffices that $Y$ is nonempty with open components.
  The product is connected exactly when $Y$ is. The same holds for path
  connectedness, both corresponding local properties, open path
  components, and the separation properties $T_0,R_0,T_1$.
* Multiplying an ambient space by $H$ times the divisor space forces
  the same three positive properties as doubling and retains $T_0$.
  It loses $R_0$. Using the large cofinite cross instead retains all
  three separation properties and forces nowhere local compactness.
  Both operations retain the four connectedness properties above
  and the property of having open path components.

For the middle calculation it matters that a strongly locally homogeneous
product with nonempty second factor would force a connected non-$R_1$
first factor to be strongly connected. For the last two, the obstruction
is basic disconnectedness of the second factor. The script uses the
catalogue's operator clauses throughout.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
