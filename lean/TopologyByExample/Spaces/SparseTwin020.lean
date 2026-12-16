/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Interval.Finset.Defs
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.SparseTwin020`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CocompactRationals
section _Consolidated_001

/-!
# The cocompact topology on the rationals

The space `TopologyByExample.CocompactRationals`.

On the rationals, declare a set open if it is empty or its complement is compact in the usual
topology. Call the resulting space `CocompactRationals`.

* It is compact: one member of an open cover leaves a usually compact remainder, which finitely
  many members cover, because every open set of `CocompactRat` is usually open.
* Translations of `ℚ` preserve usual compactness, so they are homeomorphisms of `CocompactRat`,
  which is therefore homogeneous; being compact, it is locally relatively compact.
* A compact subset `K` of `CocompactRat` is usually closed: if `c n ∈ K` converge usually to
  `z ∉ K`, the sets complementary to `{z} ∪ {c n | n ≥ m}` are open, increase with `m` and cover
  `K`, but none contains `K`.
* It is not locally compact: a compact neighbourhood of `0` missing `1` would be usually closed,
  and its usual open complement, which contains `1`, would lie in the usually compact complement of
  an open set; but compact subsets of `ℚ` have empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The rationals, to be given the cocompact topology. -/
def CocompactRationals : Type := ℚ

namespace CocompactRationals

/-- The identification of the rationals with `CocompactRationals`. -/
def ofRat : ℚ ≃ CocompactRationals := Equiv.refl ℚ

/-- If every member of `S` is empty or has usually compact complement, then the complement of the
union of `S` is usually closed. -/
theorem isClosed_preimage_compl_sUnion (S : Set (Set CocompactRationals))
    (h : ∀ U ∈ S, U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ)) :
    IsClosed (ofRat ⁻¹' (⋃₀ S)ᶜ) := by
  rw [compl_sUnion, preimage_sInter]
  refine isClosed_biInter fun V hV ↦ ?_
  obtain ⟨U, hU, rfl⟩ := hV
  rcases h U hU with rfl | hc
  · simp
  · exact hc.isClosed

/-- The open sets are the empty set and the sets whose complement is compact in the usual
topology of `ℚ`. -/
instance : TopologicalSpace CocompactRationals where
  IsOpen U := U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    refine Or.inr ?_
    rw [compl_inter, preimage_union]
    exact hU.union hV
  isOpen_sUnion S h := by
    by_cases hS : ∀ U ∈ S, U = ∅
    · exact Or.inl (sUnion_eq_empty.2 hS)
    obtain ⟨U, hU, hne⟩ : ∃ U ∈ S, U ≠ ∅ := by
      by_contra hc
      exact hS fun U hU ↦ by_contra fun hne ↦ hc ⟨U, hU, hne⟩
    refine Or.inr ((h U hU).resolve_left hne |>.of_isClosed_subset
      (isClosed_preimage_compl_sUnion S h) ?_)
    exact preimage_mono (compl_subset_compl.2 (subset_sUnion_of_mem hU))

/-- The open sets of `CocompactRationals`. -/
theorem isOpen_iff {U : Set CocompactRationals} : IsOpen U ↔ U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ) :=
  Iff.rfl

/-- A set whose complement is compact in the usual topology is open. -/
theorem isOpen_of_isCompact {U : Set CocompactRationals} (h : IsCompact (ofRat ⁻¹' Uᶜ)) :
    IsOpen U :=
  Or.inr h

/-- Every open set of `CocompactRationals` is open in the usual topology. -/
theorem continuous_ofRat : Continuous ofRat := by
  refine continuous_def.2 fun U hU ↦ ?_
  rcases hU with rfl | hU
  · simp
  · rw [← isClosed_compl_iff, ← preimage_compl]
    exact hU.isClosed

/-- A homeomorphism of `ℚ` induces a homeomorphism of `CocompactRationals`. -/
def homeomorph (h : ℚ ≃ₜ ℚ) : CocompactRationals ≃ₜ CocompactRationals :=
  have key : ∀ h : ℚ ≃ₜ ℚ, Continuous (ofRat ∘ h ∘ ofRat.symm) := fun h ↦ by
    refine continuous_def.2 fun U hU ↦ ?_
    rcases hU with rfl | hU
    · exact Or.inl (preimage_empty)
    refine Or.inr ?_
    have : ofRat ⁻¹' (ofRat ∘ h ∘ ofRat.symm ⁻¹' U)ᶜ = h ⁻¹' (ofRat ⁻¹' Uᶜ) := rfl
    rw [this]
    exact h.isCompact_preimage.2 hU
  { toEquiv := (ofRat.symm.trans h.toEquiv).trans ofRat
    continuous_toFun := key h
    continuous_invFun := key h.symm }

/-- `CocompactRationals` is compact. -/
instance : CompactSpace CocompactRationals := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (ofRat 0)))
  have hK : IsCompact (ofRat '' (ofRat ⁻¹' (U i)ᶜ)) :=
    ((hUo i).resolve_left (ne_of_mem_of_not_mem' hi (notMem_empty _))).image continuous_ofRat
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo fun x hx ↦ hcov (mem_univ x)
  refine ⟨insert i t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨ofRat.symm x, hx, ofRat.apply_symm_apply x⟩)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- `CocompactRationals` is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace CocompactRationals :=
  ⟨fun x y ↦ ⟨homeomorph (Homeomorph.addRight (ofRat.symm y - ofRat.symm x)), by
    change ofRat (ofRat.symm x + (ofRat.symm y - ofRat.symm x)) = y
    rw [add_sub_cancel, Equiv.apply_symm_apply]⟩⟩

/-- `CocompactRationals` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace CocompactRationals :=
  ⟨fun _ ↦ ⟨univ, isOpen_univ, mem_univ _, isCompact_univ.of_isClosed_subset isClosed_closure
    (subset_univ _)⟩⟩

/-- A compact subset of `CocompactRationals` is closed in the usual topology of `ℚ`. -/
theorem isClosed_preimage_of_isCompact {K : Set CocompactRationals} (hK : IsCompact K) :
    IsClosed (ofRat ⁻¹' K) := by
  refine closure_subset_iff_isClosed.1 fun z hz ↦ ?_
  by_contra hzK
  obtain ⟨c, hcK, hc⟩ := mem_closure_iff_seq_limit.1 hz
  let T : ℕ → Set ℚ := fun m ↦ insert z (range fun n ↦ c (n + m))
  have hT : ∀ m, IsCompact (T m) := fun m ↦
    (hc.comp (tendsto_add_atTop_nat m)).isCompact_insert_range
  let V : ℕ → Set CocompactRationals := fun m ↦ (ofRat '' T m)ᶜ
  have hVo : ∀ m, IsOpen (V m) := fun m ↦ isOpen_of_isCompact (by
    rw [compl_compl, ofRat.preimage_image]; exact hT m)
  have hcov : K ⊆ ⋃ m, V m := by
    intro k hk
    have hkz : ofRat.symm k ≠ z := fun h ↦ hzK (by
      change ofRat z ∈ K; rw [← h, Equiv.apply_symm_apply]; exact hk)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hc.eventually_ne hkz.symm)
    refine mem_iUnion.2 ⟨N, fun ⟨q, hq, hqk⟩ ↦ ?_⟩
    have hq' : q = ofRat.symm k := by rw [← hqk, Equiv.symm_apply_apply]
    rcases hq with hq | ⟨n, hn⟩
    · exact hkz (hq' ▸ hq)
    · exact hN (n + N) (Nat.le_add_left N n) (hn.trans hq')
  have hdir : Directed (· ⊆ ·) V := by
    refine Monotone.directed_le fun m m' hmm' ↦ compl_subset_compl.2 (image_mono ?_)
    rintro q (hq | ⟨n, rfl⟩)
    · exact Or.inl hq
    · exact Or.inr ⟨n + (m' - m), by simp only; congr 1; omega⟩
  obtain ⟨M, hM⟩ := hK.elim_directed_cover V hVo hcov hdir
  exact hM (hcK M) ⟨c M, Or.inr ⟨0, by simp⟩, rfl⟩

/-- `CocompactRationals` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CocompactRationals := by
  intro h
  have hn : ({ofRat 1}ᶜ : Set CocompactRationals) ∈ 𝓝 (ofRat 0) := by
    refine (isOpen_of_isCompact ?_).mem_nhds
      (mem_compl_singleton_iff.2 (ofRat.injective.ne (by norm_num)))
    rw [compl_compl, ← image_singleton, ofRat.preimage_image]
    exact isCompact_singleton
  obtain ⟨s, hs, hsn, hsc⟩ := h.local_compact_nhds _ _ hn
  obtain ⟨V, hVs, hVo, hV0⟩ := mem_nhds_iff.1 hs
  have hK : IsCompact (ofRat ⁻¹' Vᶜ) :=
    hVo.resolve_left (ne_of_mem_of_not_mem' hV0 (notMem_empty _))
  have h1 : (1 : ℚ) ∈ interior (ofRat ⁻¹' Vᶜ) := by
    refine mem_interior.2 ⟨(ofRat ⁻¹' s)ᶜ, fun q hq hqV ↦ hq (hVs hqV),
      (isClosed_preimage_of_isCompact hsc).isOpen_compl, fun h ↦ hsn h rfl⟩
  rw [Rat.interior_compact_eq_empty hK] at h1
  exact h1

end CocompactRationals

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountablyClosedCantor
section _Consolidated_002

/-!
# The Cantor space with all countable sets made closed

On `ℕ → Bool` take the topology generated by the open sets of the product topology and the
complements of countable sets: a set `W` is open when each of its points has a product-open
neighbourhood `U` and a countable set `K` not containing the point with `U \ K ⊆ W`.

* Coordinatewise addition of a fixed sequence (mod 2) is a product homeomorphism preserving
  countable sets, so the space is homogeneous. Product clopen sets stay clopen, so it is totally
  separated.
* Nonempty product-open sets are uncountable, so `U \ K` is product-dense in `U`. Hence the
  closure of a new open set `R` contains its product closure, and a regular open set `R` of the
  new topology is product-open: around each of its points it contains a set `U \ K`, hence `U`.
* The complement of a countable product-dense set is open in the new topology but contains no
  nonempty product-open set, so it contains no regular open neighbourhood of its points: the space
  is not semiregular.

The declarations are in the namespace `TopologyByExample.CountablyClosedCantor`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyClosedCantor

/-- The set `ℕ → Bool`, to be given a finer topology. -/
def CR : Type := ℕ → Bool

/-- The identity from the Cantor space. -/
def ofC : (ℕ → Bool) → CR := id

/-- The identity to the Cantor space. -/
def toC : CR → (ℕ → Bool) := id

instance : TopologicalSpace CR where
  IsOpen W := ∀ x ∈ W, ∃ U : Set (ℕ → Bool), IsOpen U ∧ toC x ∈ U ∧
    ∃ K : Set (ℕ → Bool), K.Countable ∧ toC x ∉ K ∧ ∀ y ∈ U \ K, ofC y ∈ W
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, id, fun _ _ ↦ trivial⟩
  isOpen_inter W W' hW hW' x hx := by
    obtain ⟨U, hU, hxU, K, hK, hxK, hUW⟩ := hW x hx.1
    obtain ⟨U', hU', hxU', K', hK', hxK', hUW'⟩ := hW' x hx.2
    refine ⟨U ∩ U', hU.inter hU', ⟨hxU, hxU'⟩, K ∪ K', hK.union hK',
      fun h ↦ h.elim hxK hxK', fun y hy ↦ ⟨hUW y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
        hUW' y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, K, hK, hxK, hUW⟩ := hS W hW x hxW
    exact ⟨U, hU, hxU, K, hK, hxK, fun y hy ↦ mem_sUnion.2 ⟨W, hW, hUW y hy⟩⟩

theorem isOpen_preimage_toC {U : Set (ℕ → Bool)} (hU : IsOpen U) : IsOpen (toC ⁻¹' U) :=
  fun _ hx ↦ ⟨U, hU, hx, ∅, countable_empty, id, fun _ hy ↦ hy.1⟩

theorem continuous_toC : Continuous toC := continuous_def.2 fun _ hU ↦ isOpen_preimage_toC hU

theorem isOpen_compl_countable {K : Set (ℕ → Bool)} (hK : K.Countable) :
    IsOpen (toC ⁻¹' Kᶜ) :=
  fun _ hx ↦ ⟨univ, isOpen_univ, trivial, K, hK, hx, fun _ hy ↦ hy.2⟩

/-- The Cantor space is uncountable. -/
theorem not_countable_cantor : ¬Countable (ℕ → Bool) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨m, hm⟩ := hf fun n ↦ !f n n
  have := congrFun hm m
  cases h' : f m m <;> simp [h'] at this

/-- Nonempty open sets of the Cantor space are uncountable. -/
theorem not_countable_of_isOpen {U : Set (ℕ → Bool)} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬U.Countable := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  set n := I.sup id + 1
  let g : (ℕ → Bool) → (ℕ → Bool) := fun w i ↦ if i < n then x i else w (i - n)
  have hg : Function.Injective g := by
    intro w w' h
    funext j
    have := congrFun h (j + n)
    simpa [g] using this
  intro hc
  refine not_countable_cantor ?_
  have hr : (range g).Countable := hc.mono fun _ ⟨w, hw⟩ ↦ hw ▸ hIU fun a ha ↦ by
    have han : a < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) (Finset.mem_coe.1 ha))
    simp only [g, han, ite_true]
    exact (hu a ha).2
  have := hr.to_subtype
  exact Function.Injective.countable (f := fun w ↦ (⟨g w, w, rfl⟩ : range g))
    fun w w' h ↦ hg (congrArg Subtype.val h)

/-- Removing a countable set from an open set of the Cantor space keeps it dense in it. -/
theorem subset_closure_diff {U K : Set (ℕ → Bool)} (hU : IsOpen U) (hK : K.Countable) :
    U ⊆ closure (U \ K) := by
  intro x hx
  rw [mem_closure_iff]
  intro V hV hxV
  by_contra h
  refine not_countable_of_isOpen (hV.inter hU) ⟨x, hxV, hx⟩ (hK.mono fun y hy ↦ ?_)
  by_contra hyK
  exact h ⟨y, hy.1, hy.2, hyK⟩

/-- The new closure of a new open set contains its product closure. -/
theorem mem_closure_of_isOpen {R : Set CR} (hR : IsOpen R) {z : CR}
    (hz : toC z ∈ closure (ofC ⁻¹' R)) : z ∈ closure R := by
  rw [mem_closure_iff]
  intro W hW hzW
  obtain ⟨U, hU, hzU, K, hK, hzK, hUW⟩ := hW z hzW
  obtain ⟨r, hrU, hrR⟩ := mem_closure_iff.1 hz U hU hzU
  obtain ⟨U', hU', hrU', K', hK', -, hUR⟩ := hR (ofC r) hrR
  have hnc := not_countable_of_isOpen (hU.inter hU') ⟨r, hrU, hrU'⟩
  obtain ⟨y, hy, hyK⟩ : ∃ y ∈ U ∩ U', y ∉ K ∪ K' := by
    by_contra! h
    exact hnc ((hK.union hK').mono h)
  exact ⟨ofC y, hUW y ⟨hy.1, fun h ↦ hyK (Or.inl h)⟩, hUR y ⟨hy.2, fun h ↦ hyK (Or.inr h)⟩⟩

/-- Regular open sets of the new topology are open in the product topology. -/
theorem isOpen_of_isRegularOpen {R : Set CR} (hR : interior (closure R) = R) :
    IsOpen (ofC ⁻¹' R) := by
  have hRo : IsOpen R := hR ▸ isOpen_interior
  set V := interior (closure (ofC ⁻¹' R))
  have hVR : V ⊆ ofC ⁻¹' R := by
    have hsub : toC ⁻¹' V ⊆ R := by
      rw [← hR]
      refine interior_maximal (fun z hz ↦ mem_closure_of_isOpen hRo (interior_subset hz))
        (isOpen_preimage_toC isOpen_interior)
    exact fun u hu ↦ hsub hu
  refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  have hx' : ofC x ∈ interior (closure R) := by rw [hR]; exact hx
  obtain ⟨W, hWR, hW, hxW⟩ := mem_interior.1 hx'
  obtain ⟨U, hU, hxU, K, hK, -, hUW⟩ := hW (ofC x) hxW
  have hfine : ofC ⁻¹' closure R ⊆ closure (ofC ⁻¹' R) :=
    continuous_toC.closure_preimage_subset (ofC ⁻¹' R)
  have hUV : U ⊆ V := by
    refine interior_maximal ?_ hU
    refine (subset_closure_diff hU hK).trans ?_
    rw [← closure_closure (s := ofC ⁻¹' R)]
    exact closure_mono fun y hy ↦ hfine (hWR (hUW y hy))
  exact ⟨U, hUV.trans hVR, hU, hxU⟩

theorem not_semiregularSpace : ¬SemiregularSpace CR := by
  intro hS
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (ℕ → Bool)
  obtain ⟨x, hx⟩ : ∃ x, x ∉ D := by
    by_contra! h
    exact not_countable_cantor (countable_univ_iff.1 (hDc.mono fun y _ ↦ h y))
  obtain ⟨R, hR, hxR, hRW⟩ := hS.isTopologicalBasis.exists_subset_of_mem_open
    (a := ofC x) hx (isOpen_compl_countable hDc)
  obtain ⟨d, hdR, hdD⟩ := hDd.inter_open_nonempty _ (isOpen_of_isRegularOpen hR) ⟨x, hxR⟩
  exact hRW hdR hdD

/-- A product homeomorphism of the Cantor space that is injective is continuous for the new
topology. -/
theorem continuous_lift {t : (ℕ → Bool) → (ℕ → Bool)} (ht : Continuous t)
    (hi : Function.Injective t) : Continuous (ofC ∘ t ∘ toC) := by
  refine continuous_def.2 fun W hW x hx ↦ ?_
  obtain ⟨U, hU, hxU, K, hK, hxK, hUW⟩ := hW _ hx
  exact ⟨t ⁻¹' U, hU.preimage ht, hxU, t ⁻¹' K, hK.preimage hi, hxK,
    fun y hy ↦ hUW (t y) ⟨hy.1, hy.2⟩⟩

/-- Adding `c` coordinatewise. -/
def addC (c : ℕ → Bool) (y : ℕ → Bool) : ℕ → Bool := fun i ↦ xor (y i) (c i)

theorem addC_addC (c y : ℕ → Bool) : addC c (addC c y) = y := by
  funext i
  simp [addC]

theorem continuous_addC (c : ℕ → Bool) : Continuous (addC c) :=
  continuous_pi fun i ↦ (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (c i))).comp
    (continuous_apply i)

/-- The homeomorphism of the new space given by adding `c`. -/
def addHomeomorph (c : ℕ → Bool) : CR ≃ₜ CR where
  toFun := ofC ∘ addC c ∘ toC
  invFun := ofC ∘ addC c ∘ toC
  left_inv y := addC_addC c y
  right_inv y := addC_addC c y
  continuous_toFun := continuous_lift (continuous_addC c)
    (Function.LeftInverse.injective (addC_addC c))
  continuous_invFun := continuous_lift (continuous_addC c)
    (Function.LeftInverse.injective (addC_addC c))

instance : HomogeneousSpace CR := by
  refine ⟨fun a b ↦ ⟨addHomeomorph fun i ↦ xor (toC a i) (toC b i), ?_⟩⟩
  change addC _ (toC a) = toC b
  funext i
  change xor (toC a i) (xor (toC a i) (toC b i)) = toC b i
  cases toC a i <;> cases toC b i <;> rfl

theorem isClopen_coord (i : ℕ) (b : Bool) : IsClopen {z : ℕ → Bool | z i = b} :=
  (isClopen_discrete ({b} : Set Bool)).preimage (continuous_apply i)

instance : TotallySeparatedSpace CR := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, toC x i ≠ toC y i := by
    by_contra! h
    exact hxy (funext h)
  refine ⟨toC ⁻¹' {z | z i = toC x i}, ⟨?_, ?_⟩, rfl, hi.symm⟩
  · rw [← isOpen_compl_iff, ← preimage_compl]
    exact isOpen_preimage_toC (isClopen_coord i (toC x i)).isClosed.isOpen_compl
  · exact isOpen_preimage_toC (isClopen_coord i (toC x i)).isOpen

end TopologyByExample.CountablyClosedCantor

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.HistoryTree
section _Consolidated_003

/-!
# A homogeneous ultraconnected space that is not locally connected

A point is a level `n ∈ ℤ` together with a finite set of integers at most `n` (a finitely
supported bit string on the integers up to `n`). A point `q` extends `p` if its level is at least
that of `p` and the two sets agree up to the level of `p`. A set is open if it is closed under
extension and, on each level, open for the topology of pointwise convergence of bit strings.

* Closed sets are closed under truncation, and any two points have a common truncation (the empty
  string at a level below both supports), so the space is ultraconnected.
* Shifting all levels and sets by an integer, and taking the symmetric difference with a fixed
  finite set (cut at each level), are homeomorphisms; together they move any point to any other.
* The set of points of level at least `0` is open. An open set inside it containing the empty
  string `x` of level `0` also contains a string of level `0` with one bit `j ≤ 0` changed; the bit
  `j` then splits the open set into two disjoint nonempty open sets. So the space is not locally
  connected.

The declarations are in the namespace `TopologyByExample.HistoryTree`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HistoryTree

/-- A level together with a finite set of integers at most the level. -/
@[ext]
structure Pt : Type where
  /-- The level. -/
  lvl : ℤ
  /-- The positions of the bits equal to one. -/
  S : Finset ℤ
  /-- Every position is at most the level. -/
  le : ∀ i ∈ S, i ≤ lvl

/-- `q` extends `p`: its level is at least that of `p`, and the sets agree up to that level. -/
def Ext (p q : Pt) : Prop := p.lvl ≤ q.lvl ∧ ∀ i ≤ p.lvl, (i ∈ q.S ↔ i ∈ p.S)

/-- Sets closed under extension. -/
def IsUp (U : Set Pt) : Prop := ∀ ⦃p q⦄, Ext p q → p ∈ U → q ∈ U

/-- The level and the bit string of a point. -/
def code (p : Pt) : ℤ × (ℤ → Bool) := (p.lvl, fun i ↦ decide (i ∈ p.S))

/-- The topology induced by `code`, open on each level for pointwise convergence. -/
@[instance_reducible]
def indT : TopologicalSpace Pt := TopologicalSpace.induced code inferInstance

/-- Open sets are the sets closed under extension that are open for `indT`. -/
instance : TopologicalSpace Pt where
  IsOpen U := IsUp U ∧ indT.IsOpen U
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, indT.isOpen_univ⟩
  isOpen_inter U V hU hV :=
    ⟨fun _ _ h hp ↦ ⟨hU.1 h hp.1, hV.1 h hp.2⟩, indT.isOpen_inter U V hU.2 hV.2⟩
  isOpen_sUnion F hF := ⟨fun _ _ h hp ↦ by
    obtain ⟨U, hUF, hpU⟩ := mem_sUnion.1 hp
    exact mem_sUnion.2 ⟨U, hUF, (hF U hUF).1 h hpU⟩, indT.isOpen_sUnion F fun U h ↦ (hF U h).2⟩

/-- A set is open if it is closed under extension and the preimage under `code` of an open
set. -/
theorem isOpenIff {U : Set Pt} : IsOpen U ↔ IsUp U ∧ ∃ t, IsOpen t ∧ code ⁻¹' t = U :=
  and_congr_right fun _ ↦ isOpen_induced_iff

/-- A set closed under extension that is the preimage of an open set under `code` is open. -/
theorem isOpenOf {U : Set Pt} (hU : IsUp U) {t : Set (ℤ × (ℤ → Bool))} (ht : IsOpen t)
    (h : code ⁻¹' t = U) : IsOpen U :=
  isOpenIff.2 ⟨hU, t, ht, h⟩

/-- Closed sets are closed under truncation. -/
theorem memOfClosed {A : Set Pt} (hA : IsClosed A) {p q : Pt} (h : Ext p q) (hq : q ∈ A) :
    p ∈ A := by
  by_contra hp
  exact (isOpen_compl_iff.2 hA).1 h hp hq

/-- The space is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace Pt := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨m, hm⟩ := (a.S ∪ b.S).bddBelow
  let k := min (min a.lvl b.lvl) (m - 1)
  let z : Pt := ⟨k, ∅, by simp⟩
  have hext (c : Pt) (hc : c.S ⊆ a.S ∪ b.S) (hcl : k ≤ c.lvl) : Ext z c := by
    refine ⟨hcl, fun i hi ↦ ⟨fun hic ↦ ?_, fun h ↦ absurd h (Finset.notMem_empty i)⟩⟩
    exfalso
    have := hm (Finset.mem_coe.2 (hc hic))
    have : k ≤ m - 1 := min_le_right _ _
    change i ≤ k at hi
    omega
  refine ⟨z, memOfClosed isClosed_closure (hext a Finset.subset_union_left ?_)
      (subset_closure rfl),
    memOfClosed isClosed_closure (hext b Finset.subset_union_right ?_) (subset_closure rfl)⟩
  · exact (min_le_left _ _).trans (min_le_left _ _)
  · exact (min_le_left _ _).trans (min_le_right _ _)

/-- A map preserving extension and acting continuously on codes is continuous. -/
theorem continuousOf {F : Pt → Pt} (hF : ∀ ⦃p q⦄, Ext p q → Ext (F p) (F q))
    {g : ℤ × (ℤ → Bool) → ℤ × (ℤ → Bool)} (hg : Continuous g) (hc : ∀ p, code (F p) = g (code p)) :
    Continuous F := by
  refine continuous_def.2 fun U hU ↦ ?_
  obtain ⟨hup, t, ht, rfl⟩ := isOpenIff.1 hU
  refine isOpenOf (fun p q h hp ↦ hup (hF h) hp) (ht.preimage hg) ?_
  ext p
  simp [hc]

/-- Shifting levels and positions by `k`. -/
def shift (k : ℤ) (p : Pt) : Pt :=
  ⟨p.lvl + k, p.S.image (· + k), fun i hi ↦ by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hi
    have := p.le a ha
    omega⟩

theorem memShift (k : ℤ) (p : Pt) (i : ℤ) : i ∈ (shift k p).S ↔ i - k ∈ p.S := by
  simp only [shift, Finset.mem_image]
  exact ⟨fun ⟨a, ha, h⟩ ↦ by rw [← h, add_sub_cancel_right]; exact ha,
    fun h ↦ ⟨i - k, h, sub_add_cancel i k⟩⟩

theorem shiftExt (k : ℤ) {p q : Pt} (h : Ext p q) : Ext (shift k p) (shift k q) := by
  refine ⟨by change p.lvl + k ≤ q.lvl + k; have := h.1; omega, fun i hi ↦ ?_⟩
  rw [memShift, memShift]
  exact h.2 _ (by change i ≤ p.lvl + k at hi; omega)

theorem continuousShift (k : ℤ) : Continuous (shift k) := by
  refine continuousOf (fun _ _ h ↦ shiftExt k h)
    (g := fun c ↦ (c.1 + k, fun i ↦ c.2 (i - k))) ?_ fun p ↦ ?_
  · exact (continuous_fst.add continuous_const).prodMk
      (continuous_pi fun i ↦ (continuous_apply (i - k)).comp continuous_snd)
  · refine Prod.ext rfl (funext fun i ↦ ?_)
    exact decide_eq_decide.2 (memShift k p i)

theorem shiftShift (k l : ℤ) (p : Pt) : shift k (shift l p) = shift (l + k) p := by
  ext i
  · simp only [shift]; ring
  · rw [memShift, memShift, memShift]; ring_nf

theorem shiftZero (p : Pt) : shift 0 p = p := by
  ext i
  · simp [shift]
  · rw [memShift, sub_zero]

/-- The shift by `k` as a homeomorphism. -/
def shiftHomeo (k : ℤ) : Pt ≃ₜ Pt where
  toFun := shift k
  invFun := shift (-k)
  left_inv p := by rw [shiftShift, add_neg_cancel, shiftZero]
  right_inv p := by rw [shiftShift, neg_add_cancel, shiftZero]
  continuous_toFun := continuousShift k
  continuous_invFun := continuousShift (-k)

/-- Symmetric difference with the part of `D` up to the level. -/
def flip (D : Finset ℤ) (p : Pt) : Pt :=
  ⟨p.lvl, symmDiff p.S (D.filter (· ≤ p.lvl)), fun i hi ↦ by
    rcases Finset.mem_symmDiff.1 hi with ⟨h, _⟩ | ⟨h, _⟩
    · exact p.le i h
    · exact (Finset.mem_filter.1 h).2⟩

theorem memFlip (D : Finset ℤ) (p : Pt) (i : ℤ) :
    i ∈ (flip D p).S ↔ (i ∈ p.S ↔ ¬ (i ∈ D ∧ i ≤ p.lvl)) := by
  simp only [flip, Finset.mem_symmDiff, Finset.mem_filter]
  tauto

theorem flipExt (D : Finset ℤ) {p q : Pt} (h : Ext p q) : Ext (flip D p) (flip D q) := by
  refine ⟨h.1, fun i hi ↦ ?_⟩
  change i ≤ p.lvl at hi
  rw [memFlip, memFlip, h.2 i hi]
  have := h.1
  have : i ≤ q.lvl := hi.trans this
  simp only [hi, this, and_true]

theorem continuousFlip (D : Finset ℤ) : Continuous (flip D) := by
  refine continuousOf (fun _ _ h ↦ flipExt D h)
    (g := fun c ↦ (c.1, fun i ↦ xor (c.2 i) (decide (i ∈ D ∧ i ≤ c.1)))) ?_ fun p ↦ ?_
  · refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
    have hc : Continuous fun c : ℤ × (ℤ → Bool) ↦ (c.1, c.2 i) :=
      continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)
    exact (continuous_of_discreteTopology (f := fun c : ℤ × Bool ↦
      xor c.2 (decide (i ∈ D ∧ i ≤ c.1)))).comp hc
  · simp only [code, Prod.mk.injEq]
    refine ⟨rfl, funext fun i ↦ ?_⟩
    have h := memFlip D p i
    change decide (i ∈ (flip D p).S) = xor (decide (i ∈ p.S)) (decide (i ∈ D ∧ i ≤ p.lvl))
    by_cases h1 : i ∈ p.S <;> by_cases h2 : i ∈ D ∧ i ≤ p.lvl <;> simp_all [or_iff_not_imp_left]

theorem flipFlip (D : Finset ℤ) (p : Pt) : flip D (flip D p) = p := by
  ext i
  · rfl
  · rw [memFlip, memFlip]
    change (_ ↔ ¬(i ∈ D ∧ i ≤ p.lvl)) ↔ _
    tauto

/-- Flipping by `D` as a homeomorphism. -/
def flipHomeo (D : Finset ℤ) : Pt ≃ₜ Pt where
  toFun := flip D
  invFun := flip D
  left_inv := flipFlip D
  right_inv := flipFlip D
  continuous_toFun := continuousFlip D
  continuous_invFun := continuousFlip D

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Pt := by
  refine ⟨fun s t ↦ ?_⟩
  let p := shift (t.lvl - s.lvl) s
  have hp : p.lvl = t.lvl := by change s.lvl + (t.lvl - s.lvl) = t.lvl; ring
  refine ⟨(shiftHomeo (t.lvl - s.lvl)).trans (flipHomeo (symmDiff p.S t.S)), ?_⟩
  change flip (symmDiff p.S t.S) p = t
  ext i
  · exact hp
  · rw [memFlip, Finset.mem_symmDiff, hp]
    have := t.le i
    have := p.le i
    rw [hp] at this
    by_cases h1 : i ∈ p.S <;> by_cases h2 : i ∈ t.S <;> simp_all

/-- The points of level at least `0` whose bit at position `j ≤ 0` is `b`. -/
def half (j : ℤ) (b : Bool) : Set Pt := {p | 0 ≤ p.lvl ∧ decide (j ∈ p.S) = b}

theorem isOpenHalf {j : ℤ} (hj : j ≤ 0) (b : Bool) : IsOpen (half j b) := by
  refine isOpenOf (t := {m : ℤ | 0 ≤ m} ×ˢ ((fun f : ℤ → Bool ↦ f j) ⁻¹' {b})) (fun p q h hp ↦ ?_)
    ((isOpen_discrete _).prod ((isOpen_discrete {b}).preimage (continuous_apply j))) rfl
  refine ⟨hp.1.trans h.1, ?_⟩
  rw [← hp.2]
  exact decide_eq_decide.2 (h.2 j (hj.trans hp.1))

/-- The space is not locally connected. -/
theorem notLocallyConnectedSpace : ¬ LocallyConnectedSpace Pt := by
  intro hlc
  let x : Pt := ⟨0, ∅, by simp⟩
  have hU : IsOpen {p : Pt | 0 ≤ p.lvl} :=
    isOpenOf (t := {m : ℤ | 0 ≤ m} ×ˢ univ) (fun p q h hp ↦ le_trans hp h.1)
      ((isOpen_discrete _).prod isOpen_univ) (by ext p; simp [code])
  obtain ⟨V, hVU, hV, hxV, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc) x _
      (hU.mem_nhds (show x ∈ {p : Pt | 0 ≤ p.lvl} from le_refl (0 : ℤ)))
  obtain ⟨-, t, ht, rfl⟩ := isOpenIff.1 hV
  let y (k : ℕ) : Pt := ⟨0, {-((k : ℤ) + 1)}, fun i hi ↦ by rw [Finset.mem_singleton.1 hi]; omega⟩
  have hlim : Tendsto (fun k ↦ code (y k)) atTop (𝓝 (code x)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.2 fun i ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop i.natAbs] with k hk
    change decide (i ∈ (∅ : Finset ℤ)) = decide (i ∈ ({-((k : ℤ) + 1)} : Finset ℤ))
    simp only [Finset.mem_singleton, Finset.notMem_empty, decide_false, eq_comm (a := false),
      decide_eq_false_iff_not]
    omega
  obtain ⟨k, hk⟩ := (hlim.eventually (ht.mem_nhds hxV)).exists
  let j : ℤ := -((k : ℤ) + 1)
  have hj : j ≤ 0 := by omega
  obtain ⟨z, hzV, hz1, hz2⟩ := hVc.isPreconnected (half j false) (half j true) (isOpenHalf hj _)
    (isOpenHalf hj _) (fun p hp ↦ by
      by_cases h : j ∈ p.S
      · exact Or.inr ⟨hVU hp, by simp [h]⟩
      · exact Or.inl ⟨hVU hp, by simp [h]⟩)
    ⟨x, hxV, le_rfl, by simp [x]⟩ ⟨y k, hk, le_rfl, by simp [y, j]⟩
  exact Bool.false_ne_true (hz1.2.symm.trans hz2.2)

end TopologyByExample.HistoryTree

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.RationalEndTree
section _Consolidated_004

/-!
# Representatives of the vertices of the rational end tree

The space `TopologyByExample.RationalEndTree`.

Consider the tree whose vertices sit on levels indexed by `ℤ`, each vertex having one parent on
the next level up and children labelled by the rationals, with any two vertices having a common
ancestor. A point of the space is a level `k` together with an eventually zero sequence of
labels `t`; it represents the vertex on level `k` whose ancestors on the levels `m ≥ k` have the
labels `t m`. The labels below `k` play no role, so each vertex is represented by many points,
and the representatives of one vertex are topologically indistinguishable: the space is not the
tree itself but a non-`T₀` space whose `T₀` quotient is the tree. Below, "vertex" means a point
of the space.

The topology is generated by the *cones* `cone k t I`, for `I ⊆ ℚ` open: all vertices on levels
`≤ k` whose ancestor on level `k` has label in `I` and whose ancestors above level `k` have the
labels given by `t`. A point lies in the closure of each of its descendants, so a common ancestor of
two vertices that lies high enough is in the closure of both: the space is ultraconnected. Level
shifts combined with translations of labels map cones to cones, and they act transitively, so the
space is homogeneous. Finally on the open cone of all descendants of the level-`1` vertex
with zero labels, the label on level `0` is a continuous map to `ℚ`, and every neighbourhood of
the vertex `(0, 0)` contains vertices with other labels on level `0`; a path-connected
neighbourhood would have connected, hence singleton, image in `ℚ`, which is impossible.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A representative of a vertex of the rational end tree: a level and an eventually zero sequence
of labels, whose values from the level upward are the labels of the vertex and of its ancestors.
The representatives of one vertex are topologically indistinguishable. -/
@[ext]
structure RationalEndTree where
  /-- The level of the vertex. -/
  level : ℤ
  /-- The labels: at the level and above, those of the vertex (at its own level) and of its
  ancestors (above it); the labels below the level play no role. -/
  label : ℤ → ℚ
  /-- The labels are eventually zero. -/
  eventually_zero : ∃ N, ∀ m ≥ N, label m = 0

namespace RationalEndTree

/-- The cone of vertices on levels `≤ k` whose ancestor on level `k` has label in `I` and whose
ancestors above level `k` have the labels given by `t`. -/
def cone (k : ℤ) (t : ℤ → ℚ) (I : Set ℚ) : Set RationalEndTree :=
  {y | y.level ≤ k ∧ y.label k ∈ I ∧ ∀ m > k, y.label m = t m}

/-- The generating family of open cones. -/
def cones : Set (Set RationalEndTree) := {s | ∃ k t I, IsOpen I ∧ s = cone k t I}

/-- The topology generated by the open cones. -/
instance : TopologicalSpace RationalEndTree := generateFrom cones

/-- Cones over open sets of labels are open. -/
theorem isOpen_cone (k : ℤ) (t : ℤ → ℚ) {I : Set ℚ} (hI : IsOpen I) : IsOpen (cone k t I) :=
  isOpen_generateFrom_of_mem ⟨k, t, I, hI, rfl⟩

/-- A point `x` specializes to `z` as soon as every cone containing `z` contains `x`. -/
theorem mem_closure_singleton {x z : RationalEndTree}
    (h : ∀ k t I, IsOpen I → z ∈ cone k t I → x ∈ cone k t I) : z ∈ closure {x} := by
  rw [← specializes_iff_mem_closure, specializes_iff_pure, nhds_generateFrom]
  refine le_iInf₂ fun s hs ↦ ?_
  obtain ⟨hzs, k, t, I, hI, rfl⟩ := hs
  exact le_principal_iff.2 (mem_pure.2 (h k t I hI hzs))

/-- The space is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace RationalEndTree := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨Nx, hx⟩ := x.eventually_zero
  obtain ⟨Ny, hy⟩ := y.eventually_zero
  let M := max (max Nx Ny) (max x.level y.level)
  let z : RationalEndTree := ⟨M, x.label, x.eventually_zero⟩
  refine ⟨z, mem_closure_singleton ?_, mem_closure_singleton ?_⟩
  · rintro k t I - ⟨hk, hkI, hkt⟩
    exact ⟨(le_max_left _ _).trans ((le_max_right _ _).trans hk), hkI, hkt⟩
  · rintro k t I - ⟨hk, hkI, hkt⟩
    have hMk : M ≤ k := hk
    have hxy : ∀ m ≥ k, y.label m = x.label m := fun m hm ↦ by
      rw [hy m (by omega), hx m (by omega)]
    refine ⟨by omega, (hxy k le_rfl).symm ▸ hkI, fun m hm ↦ ?_⟩
    rw [hxy m hm.le]
    exact hkt m hm

/-- Shift levels by `d` and translate labels by an eventually zero `δ`. -/
def shift (d : ℤ) (δ : ℤ → ℚ) (hδ : ∃ N, ∀ m ≥ N, δ m = 0) (y : RationalEndTree) :
    RationalEndTree where
  level := y.level + d
  label m := y.label (m - d) + δ m
  eventually_zero := by
    obtain ⟨N, hN⟩ := y.eventually_zero
    obtain ⟨N', hN'⟩ := hδ
    exact ⟨max (N + d) N', fun m hm ↦ by rw [hN (m - d) (by omega), hN' m (by omega), add_zero]⟩

/-- Shifts are continuous: they map cones to cones. -/
theorem continuous_shift (d : ℤ) (δ : ℤ → ℚ) (hδ : ∃ N, ∀ m ≥ N, δ m = 0) :
    Continuous (shift d δ hδ) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨k, t, I, hI, rfl⟩
  have : shift d δ hδ ⁻¹' cone k t I =
      cone (k - d) (fun m ↦ t (m + d) - δ (m + d)) ((· + δ k) ⁻¹' I) := by
    ext y
    simp only [cone, shift, mem_preimage, mem_ofPred_eq]
    refine and_congr (by omega) (and_congr Iff.rfl ⟨fun h m hm ↦ ?_, fun h m hm ↦ ?_⟩)
    · have := h (m + d) (by omega)
      rw [add_sub_cancel_right] at this
      rw [← this]
      ring
    · have := h (m - d) (by omega)
      rw [sub_add_cancel] at this
      rw [this]
      ring
  rw [this]
  exact isOpen_cone _ _ (hI.preimage (continuous_id.add continuous_const))

/-- The translation undoing `shift d δ`. -/
theorem shift_shift (d : ℤ) (δ : ℤ → ℚ) (hδ : ∃ N, ∀ m ≥ N, δ m = 0)
    (hδ' : ∃ N, ∀ m ≥ N, -δ (m - -d) = 0) (y : RationalEndTree) :
    shift (-d) (fun m ↦ -δ (m - -d)) hδ' (shift d δ hδ y) = y := by
  ext
  · simp [shift]
  · simp [shift]

/-- The translation undoing `shift (-d) δ'`. -/
theorem shift_shift' (d : ℤ) (δ : ℤ → ℚ) (hδ : ∃ N, ∀ m ≥ N, δ m = 0)
    (hδ' : ∃ N, ∀ m ≥ N, -δ (m - -d) = 0) (y : RationalEndTree) :
    shift d δ hδ (shift (-d) (fun m ↦ -δ (m - -d)) hδ' y) = y := by
  ext
  · simp [shift]
  · simp [shift]

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace RationalEndTree := by
  refine ⟨fun x y ↦ ?_⟩
  let d := y.level - x.level
  let δ : ℤ → ℚ := fun m ↦ y.label m - x.label (m - d)
  have hδ : ∃ N, ∀ m ≥ N, δ m = 0 := by
    obtain ⟨Nx, hx⟩ := x.eventually_zero
    obtain ⟨Ny, hy⟩ := y.eventually_zero
    exact ⟨max Ny (Nx + d), fun m hm ↦ by
      simp only [δ]
      rw [hy m (by omega), hx (m - d) (by omega), sub_zero]⟩
  have hδ' : ∃ N, ∀ m ≥ N, -δ (m - -d) = 0 := by
    obtain ⟨N, hN⟩ := hδ
    exact ⟨N - d, fun m hm ↦ by rw [hN _ (by omega), neg_zero]⟩
  refine ⟨⟨⟨shift d δ hδ, shift (-d) (fun m ↦ -δ (m - -d)) hδ', shift_shift d δ hδ hδ',
    shift_shift' d δ hδ hδ'⟩, continuous_shift d δ hδ, continuous_shift (-d) _ hδ'⟩, ?_⟩
  ext
  · simp [shift, d]
  · simp [shift, δ]

/-- The vertex on level `0` with all labels zero. -/
def base : RationalEndTree := ⟨0, 0, ⟨0, fun _ _ ↦ rfl⟩⟩

/-- The vertex on level `0` with label `ε` there and zero labels above. -/
def point (ε : ℚ) : RationalEndTree :=
  ⟨0, fun m ↦ if m = 0 then ε else 0, ⟨1, fun m hm ↦ by simp [show m ≠ 0 by omega]⟩⟩

/-- The point with label `0` is the base vertex. -/
theorem point_zero : point 0 = base := by
  ext
  · rfl
  · simp [point, base]

/-- Moving the label on level `0` is continuous. -/
theorem continuous_point : Continuous point := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨k, t, I, hI, rfl⟩
  refine isOpen_iff_mem_nhds.2 fun ε hε ↦ ?_
  obtain ⟨hk, hkI, hkt⟩ := hε
  have hk' : (0 : ℤ) ≤ k := hk
  have habove : ∀ ε' : ℚ, ∀ m > k, (point ε').label m = t m := fun ε' m hm ↦ by
    have := hkt m hm
    simp only [point, show m ≠ 0 by omega, ite_false] at this ⊢
    exact this
  by_cases hk0 : k = 0
  · subst hk0
    have : I ∈ 𝓝 ε := hI.mem_nhds (by simpa [point] using hkI)
    filter_upwards [this] with ε' hε'
    exact ⟨hk, by simpa [point] using hε', habove ε'⟩
  · refine Filter.Eventually.of_forall fun ε' ↦ ⟨hk, ?_, habove ε'⟩
    simpa [point, hk0] using hkI

/-- The level-`0` label. -/
def labelZero (y : RationalEndTree) : ℚ := y.label 0

/-- The level-`0` label is continuous on the cone of descendants of the zero vertex on
level `1`. -/
theorem continuousOn_labelZero : ContinuousOn labelZero (cone 0 0 univ) := by
  intro y hy
  refine ContinuousAt.continuousWithinAt (tendsto_nhds.2 fun J hJ hyJ ↦ ?_)
  exact Filter.mem_of_superset ((isOpen_cone 0 y.label hJ).mem_nhds ⟨hy.1, hyJ, fun _ _ ↦ rfl⟩)
    fun z hz ↦ hz.2.1

/-- The space is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace RationalEndTree := by
  intro h
  have hU : cone 0 0 univ ∈ 𝓝 base :=
    (isOpen_cone 0 0 isOpen_univ).mem_nhds ⟨le_rfl, mem_univ _, fun _ _ ↦ rfl⟩
  obtain ⟨V, ⟨hV, hVpc⟩, hVU⟩ := (h.path_connected_basis base).mem_iff.1 hU
  have hpre : point ⁻¹' V ∈ 𝓝 (0 : ℚ) := by
    rw [← point_zero] at hV
    exact continuous_point.continuousAt hV
  have h1 : ∀ᶠ ε in 𝓝[≠] (0 : ℚ), ε ∈ point ⁻¹' V := mem_nhdsWithin_of_mem_nhds hpre
  have h2 : ∀ᶠ ε in 𝓝[≠] (0 : ℚ), ε ≠ 0 := self_mem_nhdsWithin
  obtain ⟨ε, hεV, hε0⟩ := (h1.and h2).exists
  have hsub := (hVpc.image' (continuousOn_labelZero.mono hVU)).isConnected.isPreconnected
    |>.subsingleton
  have := hsub ⟨base, mem_of_mem_nhds hV, rfl⟩ ⟨point ε, hεV, rfl⟩
  simp [labelZero, base, point] at this
  exact hε0 this.symm

end RationalEndTree

end TopologyByExample

end
end _Consolidated_004
