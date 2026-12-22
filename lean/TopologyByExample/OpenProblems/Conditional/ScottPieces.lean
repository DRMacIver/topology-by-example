/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin047
import all TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.ScottCompactGenerators
import all TopologyByExample.Theorems.ScottCompactGenerators

/-!
# Countably generated pieces of Scott dcpos

In a core-compact Scott dcpo, countable generation of relatively open sets by principal
upper sets forces sobriety. We use this to show that countably many countably generated
pieces cannot cover a nonsober example, that a first-countable example always has a proper
closed piece without this property, and that a suitable subspace of a countably generated
space is sober. A pseudo-intersection replaces
countability of the generators when one only wants to cover countable sets.

The theorems `finite_cover` and `obstruction` reproduce the argument developed by Codex
(OpenAI's AI model) under the direction of Deklan Webster. The locally compact version of the
latter is Corollary 5.3 of Zhengmao He, arXiv:2612.04077.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottPieces

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X] {A : Set X}

/-- A sequence in a set way below an open set has infinitely many terms above one point
of that open set. -/
public theorem lower_bound {V U : Set X} (ho : IsOpen U) (hw : WayBelowOpen V U)
    (a : ℕ → X) (ha : ∀ n, a n ∈ V) : ∃ d ∈ U, ∀ n : ℕ, ∃ j ≥ n, SpecLE d (a j) := by
  by_contra! ht
  let W := CountableScott.avoid U a
  have cov : U ⊆ ⋃₀ range W := fun x hx ↦ by
    obtain ⟨n, hn⟩ := ht x hx
    exact mem_sUnion.mpr ⟨W n, mem_range_self n, hx, hn⟩
  have hd : DirectedOn (· ⊆ ·) (range W) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨W (max i j), mem_range_self _, fun _ hx ↦
      ⟨hx.1, fun n hn ↦ hx.2 n ((le_max_left _ _).trans hn)⟩, fun _ hx ↦
      ⟨hx.1, fun n hn ↦ hx.2 n ((le_max_right _ _).trans hn)⟩⟩
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hw.directed_cover (range_nonempty W) hd (by
    rintro _ ⟨i, rfl⟩
    exact CountableScott.isOpen_avoid ho a ht i) cov
  exact (hsub (ha n)).2 n le_rfl (specLE_refl _)

private theorem no_sequence (ha : IsClosed A) {U V F : Set X} (ho : IsOpen U)
    (hw : WayBelowOpen V U) (hs : A ∩ U ⊆ saturation F) (a : ℕ → X)
    (haV : ∀ n, a n ∈ A ∩ V) (h : ∀ f ∈ F, ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE f (a n)) : False := by
  obtain ⟨d, hd, hj⟩ := lower_bound ho hw a fun n ↦ (haV n).2
  obtain ⟨m, -, hm⟩ := hj 0
  have hdA : d ∈ A := closure_minimal (singleton_subset_iff.mpr (haV m).1) ha hm
  obtain ⟨f, hf, hfd⟩ := mem_saturation_iff.mp (hs ⟨hdA, hd⟩)
  obtain ⟨j, hj'⟩ := h f hf
  obtain ⟨n, hn, hdn⟩ := hj j
  exact hj' n hn (hfd.trans hdn)

/-- Countably many generators on an open set can be thinned to finitely many on a set
way below it. -/
public theorem finite_cover (ha : IsClosed A) {U V F : Set X} (ho : IsOpen U)
    (hw : WayBelowOpen V U) (hc : F.Countable) (hs : A ∩ U ⊆ saturation F) :
    ∃ G ⊆ F, G.Finite ∧ A ∩ V ⊆ saturation G := by
  classical
  rcases F.eq_empty_or_nonempty with rfl | hf
  · exact ⟨∅, subset_rfl, finite_empty, (inter_subset_inter_right _ hw.1).trans hs⟩
  obtain ⟨u, rfl⟩ := hc.exists_eq_range hf
  by_contra! h
  have bad (n : ℕ) : ∃ x ∈ A ∩ V, x ∉ saturation (u '' Iic n) :=
    not_subset.mp (h _ (image_subset_range _ _) ((finite_Iic n).image u))
  choose a haV hn using bad
  refine no_sequence ha ho hw hs a haV ?_
  rintro _ ⟨k, rfl⟩
  exact ⟨k, fun n hkn h ↦ hn n (mem_saturation_iff.mpr ⟨_, ⟨k, hkn, rfl⟩, h⟩)⟩

/-- If every family of sets of naturals indexed by the generators, all of whose finite
intersections are infinite, has an infinite pseudo-intersection, then countable parts of a set
way below the generated open set need only finitely many generators. This applies whenever
there are fewer generators than the pseudo-intersection number. -/
public theorem finite_cover_countable (ha : IsClosed A) {U V F N : Set X} (ho : IsOpen U)
    (hw : WayBelowOpen V U) (hs : A ∩ U ⊆ saturation F)
    (hp : ∀ B : F → Set ℕ, (∀ G : Finset F, (⋂ f ∈ G, B f).Infinite) →
      ∃ P : Set ℕ, P.Infinite ∧ ∀ f, (P \ B f).Finite)
    (hN : N.Countable) (hNV : N ⊆ A ∩ V) :
    ∃ G ⊆ F, G.Finite ∧ N ⊆ saturation G := by
  classical
  rcases N.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, empty_subset _, finite_empty, empty_subset _⟩
  obtain ⟨u, rfl⟩ := hN.exists_eq_range hne
  have hu (n : ℕ) : u n ∈ A ∩ V := hNV (mem_range_self n)
  by_contra! h
  choose g hgF hgu using fun n ↦ mem_saturation_iff.mp (hs ⟨(hu n).1, hw.1 (hu n).2⟩)
  obtain ⟨P, hP, hPB⟩ := hp (fun f ↦ {n | ¬SpecLE f.val (u n)}) fun G hfin ↦ by
    refine h (Subtype.val '' (G : Set F) ∪ g '' ⋂ f ∈ G, {n | ¬SpecLE f.val (u n)})
      (union_subset (by rintro _ ⟨f, -, rfl⟩; exact f.property)
        (by rintro _ ⟨n, -, rfl⟩; exact hgF n))
      ((G.finite_toSet.image _).union (hfin.image g)) ?_
    rintro _ ⟨n, rfl⟩
    by_cases hn : n ∈ ⋂ f ∈ G, {n | ¬SpecLE f.val (u n)}
    · exact mem_saturation_iff.mpr ⟨g n, Or.inr (mem_image_of_mem g hn), hgu n⟩
    · simp only [mem_iInter, mem_ofPred_eq, not_forall, not_not] at hn
      obtain ⟨f, hf, hfn⟩ := hn
      exact mem_saturation_iff.mpr ⟨f, Or.inl ⟨f, hf, rfl⟩, hfn⟩
  have : Infinite P := hP.to_subtype
  let e := Nat.orderEmbeddingOfSet P
  have heP (n : ℕ) : e n ∈ P := by
    simp only [e, Nat.orderEmbeddingOfSet_apply, Subtype.coe_prop]
  refine no_sequence ha ho hw hs (fun n ↦ u (e n)) (fun n ↦ hu _) fun f hf ↦ ?_
  obtain ⟨m, hm⟩ := (hPB ⟨f, hf⟩).bddAbove
  refine ⟨m + 1, fun n hn hfn ↦ ?_⟩
  have h₁ : e n ≤ m := hm ⟨heP n, fun h ↦ h hfn⟩
  have h₂ : n ≤ e n := e.strictMono.id_le n
  omega

variable [DSpace X] [CoreCompactSpace X]

/-- In a closed irreducible set without a generic point, some nonempty relatively open region
contains no countable set generating a set with relative interior. -/
public theorem obstruction (ha : IsClosed A) (hi : IsIrreducible A)
    (hn : ¬ ∃ x, IsGenericPoint x A) :
    ∃ U : Set X, IsOpen U ∧ (A ∩ U).Nonempty ∧
      ∀ F ⊆ A ∩ U, F.Countable → ∀ V : Set X, IsOpen V →
        (A ∩ V).Nonempty → ¬ A ∩ V ⊆ saturation F := by
  classical
  by_contra! h
  let K : Set (Set X) := {S | ∃ F : Set X, F ⊆ A ∧ F.Finite ∧ S = saturation F ∧
    ∃ V : Set X, IsOpen V ∧ (A ∩ V).Nonempty ∧ A ∩ V ⊆ S}
  have refine_open (U : Set X) (ho : IsOpen U) (hu : (A ∩ U).Nonempty) :
      ∃ S ∈ K, S ⊆ U := by
    obtain ⟨F, hf, hc, V, hv, ⟨x, hxa, hxv⟩, hs⟩ := h U ho hu
    obtain ⟨W, hw, hxw, hb⟩ := CoreCompactSpace.exists_wayBelowOpen V hv x hxv
    obtain ⟨G, hg, hgfin, hcov⟩ := finite_cover ha hv hb hc hs
    refine ⟨saturation G, ⟨G, hg.trans (hf.trans inter_subset_left), hgfin, rfl,
      W, hw, ⟨x, hxa, hxw⟩, hcov⟩, ?_⟩
    exact fun _ hy ↦ hy U ⟨ho, hg.trans (hf.trans inter_subset_right)⟩
  have hne : K.Nonempty := by
    obtain ⟨S, hs, -⟩ := refine_open univ isOpen_univ (by simpa using hi.1)
    exact ⟨S, hs⟩
  have hdir : DirectedOn (· ⊇ ·) K := by
    intro S hs T ht
    have hs₀ := hs
    have ht₀ := ht
    obtain ⟨_, -, -, -, V, hv, hvn, hvs⟩ := hs
    obtain ⟨_, -, -, -, W, hw, hwn, hwt⟩ := ht
    obtain ⟨R, hr, hsub⟩ := refine_open _ (hv.inter hw) (hi.2 V W hv hw hvn hwn)
    have lift (Q : Set X) (hq : Q ∈ K) (hRQ : A ∩ R ⊆ Q) : R ⊆ Q := by
      obtain ⟨F, hf, -, rfl, -⟩ := hr
      obtain ⟨G, -, -, rfl, -⟩ := hq
      intro y hy
      obtain ⟨x, hxF, hxy⟩ := mem_saturation_iff.mp hy
      exact isSaturated_iff_forall_specLE.mp (isSaturated_saturation G)
        x (hRQ ⟨hf hxF, subset_saturation _ hxF⟩) y hxy
    exact ⟨R, hr, lift S hs₀ fun _ hx ↦ hvs ⟨hx.1, (hsub hx.2).1⟩,
      lift T ht₀ fun _ hx ↦ hwt ⟨hx.1, (hsub hx.2).2⟩⟩
  have hc (S) (hs : S ∈ K) : @IsCompact X (specUpper X) S := by
    obtain ⟨F, -, hf, rfl, -⟩ := hs
    have he : saturation F = @saturation X (specUpper X) F := by
      apply Subset.antisymm
      · intro y hy W hw
        obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp hy
        exact hw.1 x (hw.2 hx) y hxy
      · exact fun _ hy ↦ hy (saturation F) ⟨isSaturated_iff_forall_specLE.mp
          (isSaturated_saturation _), subset_saturation _⟩
    rw [he]
    exact @IsCompact.saturation X (specUpper X) F (@Set.Finite.isCompact X (specUpper X) F hf)
  have hclosed : @IsClosed X (specUpper X) A :=
    @isOpen_compl_iff X A (specUpper X) |>.mp
      (fun _ hx _ hxy ↦ specLE_iff_forall_isOpen.mp hxy _ ha.isOpen_compl hx)
  have hm (S) (hs : S ∈ K) : (S ∩ A).Nonempty := by
    obtain ⟨_, -, -, -, _, -, ⟨x, hx⟩, he⟩ := hs
    exact ⟨x, he hx, hx.1⟩
  obtain ⟨D, hd, -, hir, hmeet⟩ :=
    @exists_irreducible_closed_inter_nonempty_of_isCompact X (specUpper X)
      K hne hdir hc A hclosed hm
  have dd : DirectedOn SpecLE D := by
    have op (x : X) : @IsOpen X (specUpper X) {y | SpecLE x y} :=
      fun _ hx _ hxy ↦ SpecLE.trans hx hxy
    intro x hx y hy
    obtain ⟨z, hz, h₁, h₂⟩ :=
      hir.2 _ _ (op x) (op y) ⟨x, hx, specLE_refl x⟩ ⟨y, hy, specLE_refl y⟩
    exact ⟨z, hz, h₁, h₂⟩
  obtain ⟨p, hp, hcl⟩ := DSpace.exists_lub_and_mem_closure D hir.1 dd
  refine hn ⟨p, subset_antisymm
    (closure_minimal (singleton_subset_iff.mpr (closure_minimal hd ha hcl)) ha) ?_⟩
  intro x hx
  apply specLE_iff_forall_isOpen.mpr
  intro U ho hu
  obtain ⟨S, hs, hsu⟩ := refine_open U ho ⟨x, hx, hu⟩
  obtain ⟨y, hy, hyd⟩ := hmeet S hs
  exact specLE_iff_forall_isOpen.mp (hp.1 y hyd) U ho (hsu hy)

/-- Traces on `B` of sets way below an open set `U` lie above countably many points of
`B ∩ U`. For a closed set this follows from quasicontinuity of `B`. -/
@[expose] public def CountablyGenerated {X : Type*} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → WayBelowOpen V U →
    ∃ S ⊆ B ∩ U, S.Countable ∧ B ∩ V ⊆ saturation S

/-- A closed irreducible set covered by countably many countably generated pieces has a
generic point. The pieces themselves need not be closed. -/
public theorem exists_generic (ha : IsClosed A) (hi : IsIrreducible A) (B : ℕ → Set X)
    (hc : A ⊆ ⋃ n, B n) (hB : ∀ n, CountablyGenerated (B n)) : ∃ x, IsGenericPoint x A := by
  by_contra hn
  obtain ⟨U, ho, ⟨x, hxA, hxU⟩, hno⟩ := obstruction ha hi hn
  obtain ⟨V, hv, hxV, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hxU
  choose S hSB hSc hS using fun n ↦ hB n U V ho hv hw
  refine hno (A ∩ ⋃ n, S n) ?_ ((countable_iUnion hSc).mono inter_subset_right)
    V hv ⟨x, hxA, hxV⟩ ?_
  · rintro y ⟨hyA, hy⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact ⟨hyA, (hSB n hn).2⟩
  · rintro y ⟨hyA, hyV⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hyA)
    obtain ⟨s, hs, hsy⟩ := mem_saturation_iff.mp (hS n ⟨hn, hyV⟩)
    exact mem_saturation_iff.mpr ⟨s, ⟨closure_minimal (singleton_subset_iff.mpr hyA) ha hsy,
      mem_iUnion.mpr ⟨n, hs⟩⟩, hsy⟩

/-- A core-compact Scott dcpo covered by countably many countably generated pieces is sober. -/
public theorem soberSpace_of_pieces (B : ℕ → Set X) (hc : ⋃ n, B n = univ)
    (hB : ∀ n, CountablyGenerated (B n)) : SoberSpace X where
  toT0Space := DSpace.t0
  sober hi ha := exists_generic ha hi B (by rw [hc]; exact subset_univ _) hB

/-- A closed irreducible set without a generic point in a first-countable core-compact Scott
dcpo has a proper closed subset which is not countably generated. -/
public theorem exists_bad_piece [FirstCountableTopology X] (ha : IsClosed A)
    (hi : IsIrreducible A) (hn : ¬ ∃ x, IsGenericPoint x A) :
    ∃ B ⊂ A, IsClosed B ∧ ¬CountablyGenerated B := by
  have hnd : ¬DirectedOn SpecLE A := by
    intro hd
    obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure A hi.nonempty hd
    exact hn ⟨z, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (ha.closure_subset hm)) ha)
      fun x hx ↦ hz.1 x hx⟩
  simp only [DirectedOn, not_forall, not_exists, not_and] at hnd
  obtain ⟨x, hx, y, hy, hxy⟩ := hnd
  obtain ⟨P, hP⟩ := (𝓝 x).exists_antitone_basis
  obtain ⟨Q, hQ⟩ := (𝓝 y).exists_antitone_basis
  let W (n : ℕ) := interior (P n) ∩ interior (Q n)
  by_contra! h
  refine hn (exists_generic ha hi (fun n ↦ A \ W n) ?_ fun n ↦ ?_)
  · intro z hz
    by_contra hzn
    have hzW (n : ℕ) : z ∈ W n := by
      by_contra hw
      exact hzn (mem_iUnion.mpr ⟨n, hz, hw⟩)
    refine hxy z hz (specLE_iff_forall_isOpen.mpr fun O ho hO ↦ ?_)
      (specLE_iff_forall_isOpen.mpr fun O ho hO ↦ ?_)
    · obtain ⟨n, -, hs⟩ := hP.toHasBasis.mem_iff.mp (ho.mem_nhds hO)
      exact hs (interior_subset (hzW n).1)
    · obtain ⟨n, -, hs⟩ := hQ.toHasBasis.mem_iff.mp (ho.mem_nhds hO)
      exact hs (interior_subset (hzW n).2)
  · obtain ⟨z, hzA, hzW⟩ := hi.isPreirreducible _ _ isOpen_interior isOpen_interior
      ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hP.mem n)⟩
      ⟨y, hy, mem_interior_iff_mem_nhds.mpr (hQ.mem n)⟩
    refine h _ ⟨sdiff_subset, fun hs ↦ (hs hzA).2 hzW⟩ ?_
    exact ha.inter (isOpen_interior.inter isOpen_interior).isClosed_compl

omit [TopologicalSpace X] [ScottTopologySpace X] [DSpace X] [CoreCompactSpace X] in
private theorem reflect {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hd : ∀ U : Set Y, IsOpen U → ∀ y ∈ U, ∃ x, f x ∈ U ∧ SpecLE (f x) y)
    {U W : Set Y} (ho : IsOpen U) (hw : IsOpen W) (h : f ⁻¹' U ⊆ f ⁻¹' W) : U ⊆ W := by
  intro y hy
  obtain ⟨x, hx, hxy⟩ := hd U ho y hy
  exact specLE_iff_forall_isOpen.mp hxy W hw (h hx)

omit [ScottTopologySpace X] [DSpace X] [CoreCompactSpace X] in
private theorem wayBelow_of_preimage {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f)
    (hd : ∀ U : Set Y, IsOpen U → ∀ y ∈ U, ∃ x, f x ∈ U ∧ SpecLE (f x) y)
    {U V : Set Y} (ho : IsOpen U) (hv : IsOpen V)
    (h : WayBelowOpen (f ⁻¹' V) (f ⁻¹' U)) : WayBelowOpen V U := by
  refine ⟨reflect hd hv ho h.1, fun 𝒰 hop hc ↦ ?_⟩
  obtain ⟨ℱ, hℱ, hfin, hcov⟩ := h.2 (preimage f '' 𝒰)
    (by rintro _ ⟨W, hW, rfl⟩; exact (hop W hW).preimage hf) (fun x hx ↦ by
      obtain ⟨W, hW, hxW⟩ := hc hx
      exact ⟨_, mem_image_of_mem _ hW, hxW⟩)
  obtain ⟨𝒢, h𝒢, hgf, rfl⟩ := exists_subset_image_finite_and.mp ⟨ℱ, hℱ, hfin, rfl⟩
  refine ⟨𝒢, h𝒢, hgf, reflect hd hv (isOpen_sUnion fun W hW ↦ hop W (h𝒢 hW)) ?_⟩
  intro x hx
  obtain ⟨_, ⟨W, hW, rfl⟩, hxW⟩ := hcov hx
  exact ⟨W, hW, hxW⟩

/-- Suppose `X` is a core-compact Scott dcpo with an inducing map into `Y`, and every point of
an open set of `Y` has a point of the image below it in that open set. If `Y` is countably
generated, then `X` is sober. -/
public theorem soberSpace_of_inducing {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : IsInducing f) (hd : ∀ U : Set Y, IsOpen U → ∀ y ∈ U, ∃ x, f x ∈ U ∧ SpecLE (f x) y)
    (hY : CountablyGenerated (univ : Set Y)) : SoberSpace X := by
  refine soberSpace_of_pieces (fun _ ↦ univ) (iUnion_const _) fun _ U V ho hv h ↦ ?_
  obtain ⟨U', hU', rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨V', hV', rfl⟩ := hf.isOpen_iff.mp hv
  obtain ⟨S, hSU, hSc, hS⟩ :=
    hY U' V' hU' hV' (wayBelow_of_preimage hf.continuous hd hU' hV' h)
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, empty_subset _, countable_empty, fun x ↦ hX.elim x⟩
  choose! g hg hgs using hd U' hU'
  refine ⟨g '' S, ?_, hSc.image g, ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨trivial, hg s (hSU hs).2⟩
  · rintro x ⟨-, hx⟩
    obtain ⟨s, hs, hsx⟩ := mem_saturation_iff.mp (hS ⟨trivial, hx⟩)
    refine mem_saturation_iff.mpr ⟨g s, mem_image_of_mem g hs, ?_⟩
    refine specLE_iff_forall_isOpen.mpr fun O ho hO ↦ ?_
    obtain ⟨O', hO', rfl⟩ := hf.isOpen_iff.mp ho
    exact specLE_iff_forall_isOpen.mp ((hgs s (hSU hs).2).trans hsx) O' hO' hO

end TopologyByExample.ScottPieces
