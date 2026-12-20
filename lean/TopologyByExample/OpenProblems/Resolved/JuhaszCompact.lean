/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Sapirovskii.Mapping
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.OpenProblems.Resolved.HusekSequences

/-!
# A long convergent sequence from a free sequence

This is the countable π-character case of the argument of I. Juhász and
Z. Szentmiklóssy, *Convergent free sequences in compact spaces*, Proc. AMS
116 (1992), 1153–1160, Theorem 1.2. We only need convergence and injectivity.
At each stage we take a countable sample from a tail of the original sequence.
The closure of this sample misses the common tail intersection by freeness.
Compactness gives a point in that closure satisfying all local π-base
requirements, and the resulting points converge.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.HusekSequences

open Set TopologicalSpace Topology Function Cardinal

variable {X : Type} [TopologicalSpace X] [CompactSpace X]

/-- Every separable Hausdorff continuous image has countable tightness when
closures of countable sets in the compact domain are first countable. -/
public theorem tight_separable_image {Y : Type} [TopologicalSpace Y] [T2Space Y] [SeparableSpace Y]
    (h : ∀ D : Set X, D.Countable → FirstCountableTopology (closure D))
    {f : X → Y} (hf : Continuous f) (hs : Surjective f) : CountablyTightSpace Y := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
  obtain ⟨s, hs'⟩ := hs.hasRightInverse
  let K := closure (s '' D)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : FirstCountableTopology K := h _ (hc.image s)
  have : CountablyTightSpace K := CompactHausdorff.sequential_countablyTight
  let g : K → Y := f ∘ Subtype.val
  have hg : Continuous g := hf.comp continuous_subtypeVal
  have hsub : D ⊆ range g :=
    fun y hy => ⟨⟨s y, subset_closure (mem_image_of_mem s hy)⟩, hs' y⟩
  have hsurj : Surjective g := fun y =>
    closure_minimal hsub (isCompact_range hg).isClosed (hd y)
  exact CompactHausdorff.countablyTightSpace_of_continuous_surjective_compact_t2 hg hsurj

/-- The uncountable cube is separable and contains an embedded copy of the
Cantor cube of weight ℵ₁, which lacks countable tightness. -/
public theorem no_cube (h : ∀ D : Set X, D.Countable → FirstCountableTopology (closure D)) :
    ¬ ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f := by
  rintro ⟨f, hf, hs⟩
  have hle : #OmegaOne ≤ #(ℕ → Bool) := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega, mk_arrow, mk_bool, mk_nat, lift_id, lift_id,
      two_power_aleph0]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ (ℕ → Bool)) := hle
  have : SeparableSpace (OmegaOne → unitInterval) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  have := tight_separable_image h hf hs
  let b : Bool → unitInterval := fun u => if u then 1 else 0
  have hi : Injective b := by
    intro u v huv
    cases u <;> cases v <;> simp_all [b]
  have he : IsEmbedding b := (continuous_of_discreteTopology.isClosedEmbedding hi).isEmbedding
  exact CompactHausdorff.not_countablyTight_cantorCube_omegaOne
    (CompactHausdorff.countablyTight_of_isEmbedding (IsEmbedding.piMap fun _ : OmegaOne => he))

end TopologyByExample.OpenProblems.Resolved.HusekSequences

namespace TopologyByExample.OpenProblems.Resolved.HusekSequences

open Set TopologicalSpace Filter Topology Function Cardinal

/-- A nonempty Gδ set contained in a first-countable subspace supplies a Gδ point
of the ambient Hausdorff space. Thus Juhász's recursion produces a free sequence
whenever every countable set has first-countable closure and there are no Gδ points. -/
public theorem free_family {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [Nonempty X] (h : ∀ x : X, ¬ IsGδ ({x} : Set X))
    (hs : ∀ A : Set X, A.Countable → FirstCountableTopology (closure A)) :
    ∃ s : OmegaOne → X, ∀ a : OmegaOne, Disjoint (closure (s '' Iio a)) (closure (s '' Ici a)) := by
  have hno : ∀ H : Set X, IsClosed H → IsGδ H → H.Nonempty → ∀ S : Set X, S.Countable →
      ¬ H ⊆ closure S := by
    rintro H _ hg ⟨x, hx⟩ S hc hsub
    have := hs S hc
    let p : closure S := ⟨x, hsub hx⟩
    obtain ⟨U, ho, he⟩ := (IsGδ.singleton p).eq_iInter_nat
    choose V hv hV using fun n ↦ isOpen_induced_iff.mp (ho n)
    have heq : H ∩ (⋂ n, V n) = {x} := by
      ext y
      constructor
      · rintro ⟨hy, hyV⟩
        have hy' : (⟨y, hsub hy⟩ : closure S) ∈ ({p} : Set (closure S)) := by
          rw [he]
          refine mem_iInter.mpr fun n ↦ ?_
          rw [← hV n]
          exact mem_iInter.mp hyV n
        exact congrArg Subtype.val (show (⟨y, hsub hy⟩ : closure S) = p from hy')
      · rintro rfl
        refine ⟨hx, mem_iInter.mpr fun n ↦ ?_⟩
        have hm := mem_iInter.mp (show p ∈ ⋂ n, U n from he ▸ mem_singleton p) n
        rw [← hV n] at hm
        exact hm
    exact h x (heq ▸ hg.inter (IsGδ.iInter_of_isOpen hv))
  have spec := Solutions.TbeOp0080.freePairs_spec hno
  let s (a : OmegaOne) := (Solutions.TbeOp0080.freePairs X a).1
  refine ⟨s, fun a ↦ (spec a).2.2.2.2.symm.mono (closure_mono ?_)
    (closure_minimal ?_ (spec a).2.2.1)⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact ⟨⟨b, hb⟩, rfl⟩
  · rintro _ ⟨b, hb, rfl⟩
    rcases (show a ≤ b from hb).eq_or_lt with rfl | hlt
    · exact (spec a).1
    · exact mem_iInter.mp ((spec b).2.1 (spec b).1) ⟨a, hlt⟩

assert_standard_axioms free_family

end TopologyByExample.OpenProblems.Resolved.HusekSequences

namespace TopologyByExample.OpenProblems.Resolved.HusekSequences

open Set Function Topology TopologicalSpace Filter Sapirovskii

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [T2Space X] in
private theorem squeeze {ι : Type} [Nonempty ι] [LinearOrder ι] (K : ι → Set X)
    (hc : ∀ i, IsClosed (K i)) (ha : Antitone K) {V : Set X}
    (ho : IsOpen V) (hs : (⋂ i, K i) ⊆ V) : ∃ i, K i ⊆ V := by
  by_contra! hn
  have hd : Antitone (fun i ↦ K i ∩ Vᶜ) :=
    fun _ _ h ↦ inter_subset_inter (ha h) subset_rfl
  have hcl (i) := (hc i).inter ho.isClosed_compl
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
    hd.directed_ge (fun i ↦ not_subset.mp (hn i)) (fun i ↦ (hcl i).isCompact) hcl
  exact (mem_iInter.mp hx (Classical.arbitrary ι)).2
    (hs (mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1))

omit [CompactSpace X] [T2Space X] in
private theorem thin {y : OmegaOne → X} {p : X}
    (ht : Tendsto y atTop (𝓝 p)) (hn : ∀ a, ∀ᶠ b in atTop, y b ≠ y a) :
    ∃ s : OmegaOne → X, Injective s ∧ Tendsto s atTop (𝓝 p) := by
  choose m hm using fun a ↦ eventually_atTop.1 (hn a)
  have step (a : OmegaOne) (f : ∀ b, b < a → OmegaOne) :
      ∃ c, a ≤ c ∧ ∀ b (h : b < a), m (f b h) ≤ c := by
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iio a).image fun b ↦ m (if h : b < a then f b h else a))
    refine ⟨max a c, le_max_left _ _, fun b h ↦ le_trans ?_ (le_max_right _ _)⟩
    apply hc
    exact ⟨b, h, by simp [h]⟩
  let g : OmegaOne → OmegaOne := wellFounded_lt.fix (fun a f ↦ (step a f).choose)
  have spec (a) : a ≤ g a ∧ ∀ b, b < a → m (g b) ≤ g a := by
    have he : g a = (step a (fun b _ ↦ g b)).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (step a (fun b _ ↦ g b)).choose_spec
  refine ⟨y ∘ g, ?_, ht.comp (tendsto_atTop_mono (f := id) (fun a ↦ (spec a).1) tendsto_id)⟩
  intro a b h
  rcases lt_trichotomy a b with hab | hab | hab
  · exact (hm _ _ ((spec b).2 a hab) h.symm).elim
  · exact hab
  · exact (hm _ _ ((spec a).2 b hab) h).elim

/-- Only countably many tail cutoffs need to be synchronized, one per member
of the local π-base of the common tail intersection. -/
public theorem limit_of_free
    (hn : ¬ ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f)
    (s : OmegaOne → X)
    (hf : ∀ a : OmegaOne, Disjoint (closure (s '' Iio a)) (closure (s '' Ici a))) :
    ∃ (t : OmegaOne → X) (p : X), Injective t ∧ Tendsto t atTop (𝓝 p) := by
  classical
  let K (a : OmegaOne) := closure (s '' Ici a)
  have ha : Antitone K := fun _ _ h ↦ closure_mono (image_mono (Ici_subset_Ici.mpr h))
  have hc (a) : IsClosed (K a) := isClosed_closure
  let Z := ⋂ a, K a
  have hz : Z.Nonempty := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    ha.directed_ge (fun a ↦ ⟨s a, subset_closure ⟨a, self_mem_Ici, rfl⟩⟩)
      (fun a ↦ (hc a).isCompact) hc
  obtain ⟨p, B, hb, hbc⟩ :=
    exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne hn (isClosed_iInter hc) hz
  have : Countable B := hbc.to_subtype
  have patch (i : B) : ∃ G : Set X, IsOpen G ∧ (Z ∩ G).Nonempty ∧
      (Subtype.val : Z → X) ⁻¹' closure G ⊆ i.val := by
    obtain ⟨hop, x, hx⟩ := hb.1 _ i.property
    obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp hop
    obtain ⟨G, ⟨hxg, hg⟩, hsub⟩ := (hasBasis_opens_closure x.val).mem_iff.mp
      (ho.mem_nhds (show x.val ∈ O from show x ∈ Subtype.val ⁻¹' O from he.symm ▸ hx))
    exact ⟨G, hg, ⟨x, x.property, hxg⟩, he ▸ preimage_mono hsub⟩
  choose G hG hmeet hsub using patch
  have pick (a : OmegaOne) (i : B) : ∃ b ≥ a, s b ∈ G i := by
    obtain ⟨z, hz, hzg⟩ := hmeet i
    obtain ⟨_, hw, b, hb, rfl⟩ := mem_closure_iff.mp (mem_iInter.mp hz a) (G i) (hG i) hzg
    exact ⟨b, hb, hw⟩
  choose k hka hkg using pick
  let N := {U : Set X // IsOpen U ∧ p.val ∈ U}
  have : Nonempty N := ⟨⟨univ, isOpen_univ, mem_univ _⟩⟩
  let I (U : N) := {i : B | i.val ⊆ (Subtype.val : Z → X) ⁻¹' U.val}
  let T (a : OmegaOne) (U : N) := closure ((s ∘ k a) '' I U)
  have hit (a) : (⋂ U, T a U).Nonempty := by
    have hd : Directed (· ⊇ ·) (T a) := by
      intro U V
      let W : N := ⟨U.val ∩ V.val, U.property.1.inter V.property.1, U.property.2, V.property.2⟩
      exact ⟨W, closure_mono (image_mono (fun _ hi _ hx ↦ (hi hx).1)),
        closure_mono (image_mono (fun _ hi _ hx ↦ (hi hx).2))⟩
    apply IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hd _
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    intro U
    obtain ⟨V, hv, hVU⟩ := hb.2 _ (U.property.1.preimage continuous_subtypeVal) U.property.2
    exact ⟨_, subset_closure ⟨⟨V, hv⟩, hVU, rfl⟩⟩
  choose y hy using hit
  have hyK (a) : y a ∈ K a := by
    apply closure_mono _ (mem_iInter.mp (hy a) (Classical.arbitrary N))
    rintro _ ⟨i, _, rfl⟩
    exact ⟨k a i, hka a i, rfl⟩
  have hyZ (a) : ∀ᶠ b in atTop, y b ≠ y a := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range (k a))
    obtain ⟨c, hc⟩ := exists_gt b
    have hya : y a ∈ closure (s '' Iio c) := by
      apply closure_mono _ (mem_iInter.mp (hy a) (Classical.arbitrary N))
      rintro _ ⟨i, _, rfl⟩
      exact ⟨k a i, (hb (mem_range_self i)).trans_lt hc, rfl⟩
    filter_upwards [eventually_ge_atTop c] with d hd h
    exact disjoint_left.mp (hf c) hya (h ▸ ha hd (hyK d))
  suffices ht : Tendsto y atTop (𝓝 p.val) by
    obtain ⟨t, ht, ht'⟩ := thin ht hyZ
    exact ⟨t, p.val, ht, ht'⟩
  rw [tendsto_def]
  intro W hw
  obtain ⟨V, ⟨hp, hv⟩, hs⟩ := (hasBasis_opens_closure p.val).mem_iff.mp hw
  let U : N := ⟨V, hv, hp⟩
  have bound (i : I U) : ∃ a, K a ∩ closure (G i.val) ⊆ V := by
    apply squeeze (fun a ↦ K a ∩ closure (G i.val))
      (fun a ↦ (hc a).inter isClosed_closure)
      (fun _ _ h ↦ inter_subset_inter (ha h) subset_rfl) hv
    intro x hx
    have hxz : x ∈ Z := mem_iInter.mpr fun a ↦ (mem_iInter.mp hx a).1
    exact i.property (show (⟨x, hxz⟩ : Z) ∈ i.val.val from hsub i.val
      (mem_iInter.mp hx (Classical.arbitrary OmegaOne)).2)
  choose m hm using bound
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range m)
  filter_upwards [eventually_ge_atTop b] with a hba
  apply hs
  apply closure_mono _ (mem_iInter.mp (hy a) U)
  rintro _ ⟨i, hi, rfl⟩
  exact hm ⟨i, hi⟩ ⟨ha ((hb (mem_range_self _)).trans hba)
    (subset_closure ⟨k a i, hka a i, rfl⟩), subset_closure (hkg a i)⟩


private theorem small_character {x : X} (h : IsGδ ({x} : Set X)) :
    topCharacterAt X x ≤ Cardinal.aleph0 := by
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.1 h
  have hx (i) : U i ∈ 𝓝 x :=
    (ho i).mem_nhds (mem_iInter.mp (he ▸ mem_singleton x) i)
  choose V hv hc hsub using fun i ↦ exists_mem_nhds_isClosed_subset (hx i)
  let K (n : ℕ) := ⋂ i ∈ Iic n, V i
  have hK (n) : IsClosed (K n) := isClosed_biInter fun i _ ↦ hc i
  have ha : Antitone K := fun _ _ h _ hz ↦
    mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hz i (le_trans hi h)
  let W (n : ℕ) := interior (K n)
  have hW (n) : x ∈ W n := mem_interior_iff_mem_nhds.mpr
    ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ hv i)
  refine le_trans (b := Cardinal.mk (range W)) ?_
    (Cardinal.le_aleph0_iff_set_countable.mpr (countable_range W))
  apply csInf_le'
  refine ⟨range W, ?_, ?_, rfl⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨isOpen_interior, hW n⟩
  · intro O ho hxo
    have hs : (⋂ n, K n) ⊆ O := by
      intro y hy
      have hy' : y ∈ ({x} : Set X) := by
        rw [he]
        exact mem_iInter.mpr fun i ↦ hsub i (mem_iInter₂.mp (mem_iInter.mp hy i) i self_mem_Iic)
      exact (show y = x from hy').symm ▸ hxo
    obtain ⟨i, hi⟩ := squeeze K hK ha ho hs
    exact ⟨_, mem_range_self i, interior_subset.trans hi⟩

/-- The positive consistency direction of the Juhász–Nyikos question (0108). -/
public theorem juhasz (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings1.PearlNewClassicNyikosJuhaszCompactC1OrW1Seq := by
  intro X t hi hc ht
  by_cases h : ∃ x : X, IsGδ ({x} : Set X)
  · obtain ⟨x, hx⟩ := h
    exact Or.inl ⟨x, small_character hx⟩
  right
  by_cases hs : ∀ D : Set X, D.Countable → FirstCountableTopology (closure D)
  · have hn := no_cube hs
    obtain ⟨s, hf⟩ := free_family (not_exists.mp h) hs
    exact limit_of_free hn s hf
  · push Not at hs
    obtain ⟨D, hd, hf⟩ := hs
    have : Countable D := hd.to_subtype
    have : SeparableSpace (closure D) :=
      SeparableSpace.of_denseRange (inclusion (subset_closure (s := D)))
        ((denseRange_inclusion_iff _).mpr subset_rfl)
    have : CompactSpace (closure D) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    obtain ⟨x, hx⟩ := not_forall.mp (mt
      (firstCountable_of_countablyCompact_of_gdeltaPoints (X := closure D)) hf)
    obtain ⟨t, ht, ht'⟩ := long_sequence ch x hx
    exact ⟨Subtype.val ∘ t, x, Subtype.val_injective.comp ht,
      (continuous_subtypeVal.tendsto x).comp ht'⟩

assert_standard_axioms juhasz

end TopologyByExample.OpenProblems.Resolved.HusekSequences
