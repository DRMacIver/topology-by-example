import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a set `F` of character at most `ℵ₀` in `X` has character at most `ℵ₀`, as a subset
of a closed subspace `A`, when viewed as the preimage of `F` in `A`. -/
private theorem charSet_preimage_val_le {X : Type u} [TopologicalSpace X] (A F : Set X)
    (hA : IsClosed A) (hF : charSet X F ≤ Cardinal.aleph0) :
    charSet A (Subtype.val ⁻¹' F) ≤ Cardinal.aleph0 := by
  obtain ⟨B, hB, hcard⟩ := charSet_le_iff.1 hF
  refine charSet_le_iff.2 ⟨(fun U : Set X => Subtype.val ⁻¹' U) '' B, ⟨?_, ?_⟩,
    Cardinal.mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hUo, hFU⟩ := hB.1 U hU
    exact ⟨hUo.preimage continuous_subtype_val, fun a ha => hFU ha⟩
  · intro V hV hKV
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    have hZ : IsOpen (W ∪ Aᶜ) := hW.union hA.isOpen_compl
    have hFZ : F ⊆ W ∪ Aᶜ := by
      intro x hx
      by_cases hxA : x ∈ A
      · exact Or.inl (hKV (show (⟨x, hxA⟩ : A) ∈ Subtype.val ⁻¹' F from hx))
      · exact Or.inr hxA
    obtain ⟨U, hU, hFU, hUZ⟩ := hB.2 (W ∪ Aᶜ) hZ hFZ
    refine ⟨Subtype.val ⁻¹' U, ⟨U, hU, rfl⟩, fun a ha => hFU ha, ?_⟩
    intro a ha
    rcases hUZ ha with h | h
    · exact h
    · exact absurd a.2 h

/-- Engelking 3.1.E(b). Every compact space is of pointwise countable type: the whole space is a
compact set through each point, and its character is at most `ℵ₀`. -/
theorem isPointwiseCountableType_of_isCompactSpace (X : Type u) [TopologicalSpace X]
    (hX : IsCompactSpace X) : IsPointwiseCountableType X := by
  unfold IsCompactSpace at hX
  obtain ⟨hT2, hcpt⟩ := hX
  unfold IsPointwiseCountableType
  refine ⟨hT2, fun x => ⟨univ, isCompact_univ, mem_univ x, ?_⟩⟩
  have hB : IsBaseAtSet (univ : Set X) ({univ} : Set (Set X)) := by
    refine ⟨fun U hU => ?_, fun V _ hUV => ⟨univ, mem_singleton _, subset_rfl, fun y _ => hUV (mem_univ y)⟩⟩
    rw [mem_singleton_iff.1 hU]
    exact ⟨isOpen_univ, subset_rfl⟩
  refine (charSet_le_mk hB).trans ?_
  rw [Cardinal.mk_singleton]
  exact Cardinal.one_lt_aleph0.le

/-- Engelking 3.1.E(b). Every first-countable Hausdorff space is of pointwise countable type: each
point is a compact set (a singleton) of character at most `ℵ₀`. -/
theorem isPointwiseCountableType_of_firstCountable_t2 (X : Type u) [TopologicalSpace X] [T2Space X]
    (hX : FirstCountable X) : IsPointwiseCountableType X := by
  unfold FirstCountable at hX
  unfold IsPointwiseCountableType
  refine ⟨inferInstance, fun x => ⟨{x}, isCompact_singleton, mem_singleton x, ?_⟩⟩
  rw [charSet_singleton]
  exact (charAt_le_character x).trans hX

/-- Engelking 3.1.E(b). A closed subspace of a space of pointwise countable type is of pointwise
countable type. -/
theorem isPointwiseCountableType_subtype_of_isClosed (X : Type u) [TopologicalSpace X] (A : Set X)
    (hX : IsPointwiseCountableType X) (hA : IsClosed A) : IsPointwiseCountableType ↥A := by
  unfold IsPointwiseCountableType at hX ⊢
  obtain ⟨hT2, hpc⟩ := hX
  refine ⟨inferInstance, fun a => ?_⟩
  obtain ⟨F, hFc, haF, hchar⟩ := hpc a.1
  refine ⟨Subtype.val ⁻¹' F, ?_, haF, charSet_preimage_val_le A F hA hchar⟩
  exact (hA.isClosedEmbedding_subtypeVal).isCompact_preimage hFc

/-- Auxiliary: in a Hausdorff space, given a compact `F` and an open `W ∋ x`, there is an open
`G ∋ x` inside `W` whose closure meets `F` only inside `W`. -/
private theorem exists_open_closure_inter_subset {X : Type u} [TopologicalSpace X] [T2Space X]
    {F W : Set X} {x : X} (hF : IsCompact F) (hW : IsOpen W) (hxW : x ∈ W) :
    ∃ G : Set X, IsOpen G ∧ x ∈ G ∧ G ⊆ W ∧ closure G ∩ F ⊆ W := by
  have hdisj : Disjoint ({x} : Set X) (F \ W) :=
    disjoint_singleton_left.2 fun h => h.2 hxW
  obtain ⟨P, Q, hP, hQ, hxP, hFQ, hPQ⟩ :=
    SeparatedNhds.of_isCompact_isCompact isCompact_singleton (hF.diff hW) hdisj
  refine ⟨P ∩ W, hP.inter hW, ⟨hxP rfl, hxW⟩, inter_subset_right, ?_⟩
  rintro y ⟨hyc, hyF⟩
  by_contra hyW
  have hcl : Disjoint (closure P) Q := hPQ.closure_left hQ
  exact hcl.ne_of_mem (closure_mono inter_subset_left hyc) (hFQ ⟨hyF, hyW⟩) rfl

/-- Auxiliary: a countable base at `K ⊆ A` in `X` restricts to a countable base at `K` in `A`. -/
private theorem charSet_subtype_le_of_base {X : Type u} [TopologicalSpace X] (A K : Set X)
    (hKA : K ⊆ A) (B : Set (Set X)) (hB : IsBaseAtSet K B) (hBc : B.Countable) :
    charSet A (Subtype.val ⁻¹' K) ≤ Cardinal.aleph0 := by
  refine charSet_le_iff.2 ⟨(fun U : Set X => Subtype.val ⁻¹' U) '' B, ⟨?_, ?_⟩,
    Cardinal.mk_le_aleph0_iff.2 (hBc.image _).to_subtype⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hUo, hKU⟩ := hB.1 U hU
    exact ⟨hUo.preimage continuous_subtype_val, fun a ha => hKU ha⟩
  · intro V hV hKV
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    have hKW : K ⊆ W := fun x hx =>
      hKV (show (⟨x, hKA hx⟩ : A) ∈ Subtype.val ⁻¹' K from hx)
    obtain ⟨U, hU, hKU, hUW⟩ := hB.2 W hW hKW
    exact ⟨Subtype.val ⁻¹' U, ⟨U, hU, rfl⟩, fun a ha => hKU ha, fun a ha => hUW ha⟩

/-- Engelking 3.1.E(b). A `G_δ` subspace of a space of pointwise countable type is of pointwise
countable type. -/
theorem isPointwiseCountableType_subtype_of_isGδ (X : Type u) [TopologicalSpace X] (A : Set X)
    (hX : IsPointwiseCountableType X) (hA : IsGδ A) : IsPointwiseCountableType ↥A := by
  obtain ⟨hT2, hpc⟩ := hX
  refine ⟨inferInstance, fun a => ?_⟩
  obtain ⟨U, hUo, hAU⟩ := hA.eq_iInter_nat
  have haU : ∀ n, a.1 ∈ U n := fun n => mem_iInter.1 (hAU ▸ a.2) n
  obtain ⟨F, hFc, haF, hchar⟩ := hpc a.1
  obtain ⟨B, hB, hBcard⟩ := charSet_le_iff.1 hchar
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hBcard
  -- Open neighbourhoods of `a`, shrunk step by step so that each closure meets `F` inside the
  -- previous set and inside `U n`.
  let S := {W : Set X // IsOpen W ∧ a.1 ∈ W}
  have step : ∀ W : S, ∃ G : S, G.1 ⊆ W.1 ∧ closure G.1 ∩ F ⊆ W.1 := fun W => by
    obtain ⟨G, hG, haG, hGW, hcl⟩ := exists_open_closure_inter_subset hFc W.2.1 W.2.2
    exact ⟨⟨G, hG, haG⟩, hGW, hcl⟩
  choose next hnext using step
  let seq : ℕ → S := fun n => Nat.rec (motive := fun _ => S) ⟨univ, isOpen_univ, mem_univ _⟩
    (fun n s => next ⟨s.1 ∩ U n, s.2.1.inter (hUo n), s.2.2, haU n⟩) n
  let G : ℕ → Set X := fun n => (seq n).1
  have hGo : ∀ n, IsOpen (G n) := fun n => (seq n).2.1
  have haG : ∀ n, a.1 ∈ G n := fun n => (seq n).2.2
  have hGsucc : ∀ n, G (n + 1) ⊆ G n ∩ U n := fun n => (hnext _).1
  have hGcl : ∀ n, closure (G (n + 1)) ∩ F ⊆ G n ∩ U n := fun n => (hnext _).2
  have hGanti : Antitone G :=
    antitone_nat_of_succ_le fun n => (hGsucc n).trans inter_subset_left
  let K : Set X := F ∩ ⋂ n, closure (G n)
  have hKG : ∀ n, K ⊆ G n ∩ U n := fun n y hy =>
    hGcl n ⟨mem_iInter.1 hy.2 (n + 1), hy.1⟩
  have hKA : K ⊆ A := fun y hy => by
    rw [hAU]
    exact mem_iInter.2 fun n => (hKG n hy).2
  have hKc : IsCompact K := hFc.inter_right (isClosed_iInter fun _ => isClosed_closure)
  have haK : a.1 ∈ K := ⟨haF, mem_iInter.2 fun n => subset_closure (haG n)⟩
  -- A countable base at `K` in `X`: the sets `V ∩ G n` with `V ∈ B`.
  let B' : Set (Set X) := (fun p : Set X × ℕ => p.1 ∩ G p.2) '' (B ×ˢ univ)
  have hB'c : B'.Countable := (hBc.prod countable_univ).image _
  have hB' : IsBaseAtSet K B' := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨⟨V, n⟩, ⟨hV, -⟩, rfl⟩
      obtain ⟨hVo, hFV⟩ := hB.1 V hV
      exact ⟨hVo.inter (hGo n), subset_inter (inter_subset_left.trans hFV)
        fun y hy => (hKG n hy).1⟩
    · intro O hO hKO
      have hdisj : Disjoint (F \ O) (⋂ n, closure (G n)) := by
        rw [Set.disjoint_left]
        intro y hy hyI
        exact hy.2 (hKO ⟨hy.1, hyI⟩)
      obtain ⟨u, hu⟩ := (hFc.diff hO).elim_finite_subfamily_closed (fun n => closure (G n))
        (fun _ => isClosed_closure) hdisj
      set N := u.sup id
      have hNsub : closure (G N) ⊆ ⋂ i ∈ u, closure (G i) := by
        refine subset_iInter₂ fun i hi => closure_mono (hGanti ?_)
        exact Finset.le_sup (f := id) hi
      have hFsub : F ⊆ O ∪ (closure (G N))ᶜ := by
        intro y hyF
        by_cases hyO : y ∈ O
        · exact Or.inl hyO
        · exact Or.inr fun hy => Set.disjoint_left.1 hu ⟨hyF, hyO⟩ (hNsub hy)
      obtain ⟨V, hV, hFV, hVsub⟩ :=
        hB.2 _ (hO.union isClosed_closure.isOpen_compl) hFsub
      refine ⟨V ∩ G N, ⟨(V, N), ⟨hV, mem_univ _⟩, rfl⟩,
        subset_inter (inter_subset_left.trans hFV) fun y hy => (hKG N hy).1, ?_⟩
      rintro y ⟨hyV, hyG⟩
      rcases hVsub hyV with h | h
      · exact h
      · exact absurd (subset_closure hyG) h
  refine ⟨Subtype.val ⁻¹' K, ?_, haK, charSet_subtype_le_of_base A K hKA B' hB' hB'c⟩
  rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe,
    inter_eq_left.2 hKA]
  exact hKc

/-! Auxiliary material for the normal counterexample: the one-point Lindelöfication `Option S` of an
uncountable set `S`. The points `some s` are isolated; a set containing the extra point `none` is
open exactly when its complement in `S` is countable. -/

/-- Auxiliary: the open-set predicate of the one-point Lindelöfication. -/
private def opOpen {S : Type u} (U : Set (Option S)) : Prop :=
  none ∈ U → {s : S | some s ∉ U}.Countable

private instance opTop (S : Type u) : TopologicalSpace (Option S) where
  IsOpen := opOpen
  isOpen_univ := fun _ => by simp
  isOpen_inter := fun U V hU hV h => by
    refine ((hU h.1).union (hV h.2)).mono fun s hs => ?_
    by_cases h1 : some s ∈ U
    · exact Or.inr fun h2 => hs ⟨h1, h2⟩
    · exact Or.inl h1
  isOpen_sUnion := fun F hF h => by
    obtain ⟨U, hUF, hnU⟩ := h
    refine Set.Countable.mono ?_ ((hF U hUF) hnU)
    intro s hs h'
    exact hs ⟨U, hUF, h'⟩

private theorem op_isOpen_singleton {S : Type u} (x : S) : IsOpen ({some x} : Set (Option S)) :=
  fun h => by simp at h

private theorem op_isOpen_co_some {S : Type u} (x : S) : IsOpen {y : Option S | y ≠ some x} :=
  fun _ => (Set.countable_singleton x).mono fun s hs => by simpa using hs

private instance opT2 (S : Type u) : T2Space (Option S) := by
  rw [t2Space_iff]
  rintro (_ | a) (_ | b) hab
  · exact absurd rfl hab
  · exact ⟨{y : Option S | y ≠ some b}, {some b}, op_isOpen_co_some b, op_isOpen_singleton b,
      hab, rfl, disjoint_singleton_right.2 fun h => h rfl⟩
  · exact ⟨{some a}, {y : Option S | y ≠ some a}, op_isOpen_singleton a, op_isOpen_co_some a,
      rfl, hab.symm, disjoint_singleton_left.2 fun h => h rfl⟩
  · exact ⟨{some a}, {some b}, op_isOpen_singleton a, op_isOpen_singleton b, rfl, rfl,
      Set.disjoint_singleton.2 hab⟩

/-- Auxiliary: two disjoint open sets, one containing `s` and one containing `a`, separate `𝓝ˢ s`
from `𝓝 a`. -/
private theorem op_disjoint_nhds {S : Type u} (s : Set (Option S)) (a : Option S)
    (t u : Set (Option S)) (ht : IsOpen t) (hu : IsOpen u) (hst : s ⊆ t) (hau : a ∈ u)
    (hdisj : Disjoint t u) : Disjoint (𝓝ˢ s) (𝓝 a) :=
  Filter.disjoint_iff.2 ⟨t, ht.mem_nhdsSet.2 hst, u, hu.mem_nhds hau, hdisj⟩

private instance opRegular (S : Type u) : RegularSpace (Option S) := by
  refine ⟨fun {s a} hs ha => ?_⟩
  rcases a with _ | x
  · exact op_disjoint_nhds s none s sᶜ (fun h => absurd h ha) hs.isOpen_compl subset_rfl ha
      disjoint_compl_right
  · exact op_disjoint_nhds s (some x) {y : Option S | y ≠ some x} {some x} (op_isOpen_co_some x)
      (op_isOpen_singleton x) (fun y hy hyx => ha (hyx ▸ hy)) rfl
      (disjoint_singleton_right.2 fun h => h rfl)

private instance opLindelof (S : Type u) : LindelofSpace (Option S) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ none))
  have hC : {s : S | some s ∉ U i0}.Countable := hU i0 hi0
  have hj : ∀ s : S, ∃ i, some s ∈ U i := fun s => mem_iUnion.1 (hcov (mem_univ _))
  choose j hj using hj
  refine ⟨insert i0 (j '' {s : S | some s ∉ U i0}), (hC.image j).insert i0, fun x _ => ?_⟩
  rcases x with _ | s
  · exact mem_biUnion (mem_insert _ _) hi0
  · by_cases h : some s ∈ U i0
    · exact mem_biUnion (mem_insert _ _) h
    · exact mem_biUnion (mem_insert_of_mem _ (mem_image_of_mem _ h)) (hj s)

/-- Auxiliary: a compact set through the extra point `none` meets only countably many isolated
points. -/
private theorem op_compact_countable {S : Type u} {F : Set (Option S)} (hF : IsCompact F) :
    {s : S | some s ∈ F}.Countable := by
  by_contra hG
  have hinf : {s : S | some s ∈ F}.Infinite := fun hfin => hG hfin.countable
  set e := Set.Infinite.natEmbedding _ hinf with he
  set D : Set S := Set.range fun n : ℕ => (e n : S) with hD
  have hDc : D.Countable := Set.countable_range _
  have hDinf : D.Infinite :=
    Set.infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hDF : ∀ d ∈ D, some d ∈ F := by
    rintro _ ⟨n, rfl⟩
    exact (e n).2
  set U0 : Set (Option S) := {x | ∀ s, x = some s → s ∉ D} with hU0
  have hU0o : IsOpen U0 := by
    intro _
    have : {s : S | some s ∉ U0} = D := by
      ext s
      simp [hU0]
    rw [this]
    exact hDc
  set U : Option S → Set (Option S) := fun i => i.elim U0 fun s => {some s} with hU
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | s)
    · exact hU0o
    · exact op_isOpen_singleton s
  have hcov : F ⊆ ⋃ i, U i := by
    intro x hx
    rcases x with _ | s
    · exact mem_iUnion.2 ⟨none, fun t ht => absurd ht (by simp)⟩
    · by_cases hsD : s ∈ D
      · exact mem_iUnion.2 ⟨some s, mem_singleton _⟩
      · exact mem_iUnion.2 ⟨none, fun t ht => by
          rw [← Option.some_injective _ ht]
          exact hsD⟩
  obtain ⟨t, hcovt⟩ := hF.elim_finite_subcover U hUo hcov
  have hfin : (some ⁻¹' (t : Set (Option S))).Finite :=
    Set.Finite.preimage (Option.some_injective S).injOn t.finite_toSet
  have hsub : D ⊆ some ⁻¹' (t : Set (Option S)) := by
    intro d hd
    obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (hcovt (hDF d hd))
    rcases i with _ | s
    · exact absurd hd (hmem d rfl)
    · have hds : d = s := Option.some_injective _ (Set.mem_singleton_iff.1 hmem)
      rw [Set.mem_preimage, hds]
      exact Finset.mem_coe.2 hi
  exact hDinf (hfin.subset hsub)

/-- Auxiliary: for a compact set `F` through `none`, the character `χ(F)` exceeds `ℵ₀`: a base at
`F` would have to be cofinal among countable subsets of the uncountable set `S`. -/
private theorem op_charSet_not_le {S : Type u} (hS : ¬ (Set.univ : Set S).Countable)
    (F : Set (Option S)) (hF : IsCompact F) (hnone : none ∈ F) :
    ¬ charSet (Option S) F ≤ Cardinal.aleph0 := by
  intro hle
  obtain ⟨B, hB, hcard⟩ := charSet_le_iff.1 hle
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hcard
  have hG := op_compact_countable hF
  have hK : (⋃ U ∈ B, {s : S | some s ∉ U}).Countable :=
    hBc.biUnion fun U hU => (hB.1 U hU).1 ((hB.1 U hU).2 hnone)
  obtain ⟨α, hα⟩ : ∃ α : S, α ∉ {s : S | some s ∈ F} ∪ ⋃ U ∈ B, {s : S | some s ∉ U} := by
    by_contra hne
    simp only [not_exists, not_not] at hne
    exact hS ((hG.union hK).mono fun α _ => hne α)
  have hV : IsOpen {x : Option S | x ≠ some α} := op_isOpen_co_some α
  have hFV : F ⊆ {x : Option S | x ≠ some α} := by
    intro x hx hxα
    subst hxα
    exact hα (Or.inl hx)
  obtain ⟨U, hUB, -, hUV⟩ := hB.2 _ hV hFV
  have hαU : some α ∈ U := by
    by_contra h
    exact hα (Or.inr (mem_biUnion hUB h))
  exact hUV hαU rfl

/-- Auxiliary: `Option S` is not of pointwise countable type, witnessed at the point `none`. -/
private theorem op_not_isPointwiseCountableType {S : Type u}
    (hS : ¬ (Set.univ : Set S).Countable) : ¬ IsPointwiseCountableType (Option S) := by
  intro hX
  unfold IsPointwiseCountableType at hX
  obtain ⟨-, h⟩ := hX
  obtain ⟨F, hFc, hnF, hle⟩ := h none
  exact op_charSet_not_le hS F hFc hnF hle

/-- Engelking 3.1.E(b). There is a normal space which is not of pointwise countable type. -/
theorem exists_isNormalSpace_not_isPointwiseCountableType :
    ∃ (X : Type u) (_ : TopologicalSpace X), IsNormalSpace X ∧ ¬ IsPointwiseCountableType X := by
  have hS : ¬ (Set.univ : Set (ULift.{u} ℝ)).Countable := by
    intro h
    have : Countable (ULift.{u} ℝ) := Set.countable_univ_iff.1 h
    have : Countable ℝ :=
      Function.Injective.countable (f := (ULift.up : ℝ → ULift.{u} ℝ))
        (fun a b h => congrArg ULift.down h)
    exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)
  refine ⟨Option (ULift.{u} ℝ), inferInstance, ⟨inferInstance, fun A B hA hB hAB => ?_⟩,
    op_not_isPointwiseCountableType hS⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    normal_separation hA hB (disjoint_iff_inter_eq_empty.2 hAB)
  exact ⟨U, V, hU, hV, hAU, hBV, disjoint_iff_inter_eq_empty.1 hUV⟩

/-- Auxiliary: the preimage under a homeomorphism of a set of character at most `ℵ₀` has character
at most `ℵ₀`. -/
private theorem charSet_preimage_homeo_le {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : Y ≃ₜ X) (F : Set X) (hF : charSet X F ≤ Cardinal.aleph0) :
    charSet Y (f ⁻¹' F) ≤ Cardinal.aleph0 := by
  obtain ⟨B, hB, hcard⟩ := charSet_le_iff.1 hF
  refine charSet_le_iff.2 ⟨(fun U : Set X => f ⁻¹' U) '' B, ⟨?_, ?_⟩,
    Cardinal.mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hUo, hFU⟩ := hB.1 U hU
    exact ⟨hUo.preimage f.continuous, fun a ha => hFU ha⟩
  · intro W hW hKW
    have hV : IsOpen (f.symm ⁻¹' W) := hW.preimage f.symm.continuous
    have hFV : F ⊆ f.symm ⁻¹' W := fun x hx => hKW (by simpa using hx)
    obtain ⟨U, hU, hFU, hUV⟩ := hB.2 (f.symm ⁻¹' W) hV hFV
    refine ⟨f ⁻¹' U, ⟨U, hU, rfl⟩, fun a ha => hFU ha, ?_⟩
    intro a ha
    simpa using hUV ha

/-- Auxiliary: a homeomorphism transports pointwise countable type. -/
private theorem pct_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsPointwiseCountableType X) : IsPointwiseCountableType Y := by
  obtain ⟨hT2, hpc⟩ := hX
  have := hT2
  refine ⟨e.symm.isEmbedding.t2Space, fun y => ?_⟩
  obtain ⟨F, hFc, hxF, hle⟩ := hpc (e.symm y)
  exact ⟨e.symm ⁻¹' F, e.symm.isCompact_preimage.2 hFc, hxF,
    charSet_preimage_homeo_le e.symm F hle⟩

/-- Engelking 3.1.E(b). Pointwise countable type is not hereditary: there are a space of pointwise
countable type and a subspace of it that is not of pointwise countable type. -/
theorem exists_isPointwiseCountableType_subspace_not :
    ∃ (X : Type u) (_ : TopologicalSpace X) (A : Set X),
      IsPointwiseCountableType X ∧ ¬ IsPointwiseCountableType ↥A := by
  have hS : ¬ (Set.univ : Set (ULift.{u} ℝ)).Countable := by
    intro h
    have : Countable (ULift.{u} ℝ) := Set.countable_univ_iff.1 h
    have : Countable ℝ :=
      Function.Injective.countable (f := (ULift.up : ℝ → ULift.{u} ℝ))
        (fun a b h => congrArg ULift.down h)
    exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)
  let L := Option (ULift.{u} ℝ)
  have hT35 : T35Space L := inferInstance
  let e : L ≃ₜ Set.range (stoneCechUnit : L → StoneCech L) :=
    isEmbedding_stoneCechUnit.toHomeomorph
  refine ⟨StoneCech L, inferInstance, Set.range (stoneCechUnit : L → StoneCech L),
    isPointwiseCountableType_of_isCompactSpace (StoneCech L) ⟨inferInstance, inferInstance⟩, ?_⟩
  intro hA
  exact op_not_isPointwiseCountableType hS (pct_of_homeo e.symm hA)

end Engelking
