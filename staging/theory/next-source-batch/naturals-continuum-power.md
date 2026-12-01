# Continuum power of the discrete naturals

Selected source: π-Base S000101, whose exact index cardinal is continuum.
The intended carrier is `unitInterval → ℕ` with the product topology. Each factor
is discrete. This is homeomorphic to a product of positive integers by shifting
values by one.

The book's Example103, pp123–124, treats all uncountable index cardinals, not just
continuum. It separates the separable case (index cardinal at most continuum) from
the nonseparable case (larger index cardinal). Source chart scope therefore needs
checking when this fixed representative is linked to the generic book example.
The source S000222, indexed by a set of size2^c, is a different future representative.

Verified in the compiled module `Spaces/NaturalsContinuumPower.lean`:
- Separability from a countable dense family in C(I,R). Integer quantization of
  those functions gives a dense countable family of N-valued functions: finite
  interpolation places prescribed coordinates strictly inside the appropriate
  integer intervals before quantization.
- Nonnormality via a closed discrete subset indexed by I. For a∈I define its
  t-coordinate to be0 when a=t and ceil(1/dist(a,t))+1 otherwise. The zero
  coordinate isolates each member. Compactness of I and the reciprocal growth
  near a proposed parameter limit make the image closed. Its cardinality is c;
  separability then permits the existing closed-discrete cardinal obstruction
  to normality. This differs from the book's direct closed-set recursion but
  concerns the exact same product space.
- Failure of first countability by choosing a coordinate outside the countable
  union of finite supports of a proposed local basis.
- Cardinality is2^c. Other book properties should follow from product structure,
  zero-dimensionality, a closed copy of Baire space, and the above obstructions.

The separate compiled module `Theorems/NaturalsPowerMetacompact.lean` proves failure
of countable metacompactness using a finite-support kernel and compatible-cylinder
fusion. The exact source is Aldaz (1997), Theorem 3.15 and Corollary 3.16,
pp. 290–291. The paper credits the direct proof to M. E. Rudin. Our
`Theorems/FiniteSupportKernel.lean` replaces the source’s delta-system step by induction
on finite support size. All 57 main properties now resolve in the staged overlay.
The space and three source differences remain staged pending independent review.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
