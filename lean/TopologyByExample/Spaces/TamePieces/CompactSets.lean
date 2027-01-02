/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TamePieces.Square
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Compact sets of the coarse punctured Cantor group

The compact sets of the coarse space `W` are compact in the Cantor group. So `W` is not compact,
and a homeomorphism that carries a point `e` far away, and only points near `e` back to `e`, is
close to the identity in the compact-open topology while its inverse is not. Hence inversion is not
continuous and the homeomorphism group of `W` is not a topological group. The square `W × W` is not
strongly locally homogeneous, since a homeomorphism that fixes a row and a column is the identity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.TamePieces

/-- The sequences used in the definition of the coarse topology: the terms are distinct, the set of
terms is not few, its further accumulation points are few, and the image under the homeomorphism
meets each translate of each of the sequences in few points. -/
public theorem seq_properties (s : Wild) :
    Injective (seq s) ∧ ¬Few (range (seq s)) ∧ Few (closure (range (seq s)) \ range (seq s)) ∧
      ∀ (s' : Wild) (t : C), Few {x | x ∈ s.val '' range (seq s) ∧ x + t ∈ range (seq s')} :=
  ⟨seq_injective s, not_few_seq s, few_closure_seq s, few_inter s⟩

/-- The homeomorphisms of the coarse space are the restrictions of the piecewise translations. -/
public theorem homeomorphisms :
    (∀ σ : W ≃ₜ W, ∃ g : C ≃ₜ C, Piecewise g ∧ ∀ x : W, val (σ x) = g (val x)) ∧
      ∀ g : C ≃ₜ C, Piecewise g → ∃ σ : W ≃ₜ W, ∀ x : W, val (σ x) = g (val x) :=
  ⟨exists_piecewise, fun _ ↦ exists_homeo⟩

/-- The identity from the punctured Cantor group to the coarse space. -/
private def toW (y : Y) : W := y

/-- The coarse topology is coarser than the topology of the punctured Cantor group. -/
private theorem continuous_toW : Continuous toW := by
  refine continuous_iff_isClosed.2 fun (E : Set W) hE ↦ ?_
  rcases isClosed_iff.1 hE with rfl | h
  · exact isClosed_univ
  · exact h.1

/-- A limit in the Cantor group of points of a compact set belongs to the set. -/
private theorem limit_mem {K : Set W} (hK : IsCompact K) {u : ℕ → C} {x : C}
    (hu : ∀ n, u n ∈ val '' K) (hx : Tendsto u atTop (𝓝 x)) : x ∈ val '' K := by
  by_contra hxK
  let T : ℕ → Set W := fun N ↦ val ⁻¹' (u '' Ici N ∪ {x})
  have hc : ∀ N, IsClosed (T N) := fun N ↦ by
    have h1 : IsClosed (u '' Ici N ∪ {x}) := by
      have h2 : u '' Ici N ∪ {x} = insert x (range fun n ↦ u (n + N)) := by
        ext w
        simp only [union_singleton, mem_insert_iff, mem_image, mem_Ici, mem_range]
        refine or_congr_right ⟨?_, ?_⟩
        · rintro ⟨n, hn, rfl⟩; exact ⟨n - N, by rw [Nat.sub_add_cancel hn]⟩
        · rintro ⟨n, rfl⟩; exact ⟨n + N, Nat.le_add_left _ _, rfl⟩
      rw [h2]
      exact ((tendsto_add_atTop_iff_nat N).2 hx).isCompact_insert_range.isClosed
    exact isClosed_iff.2 (.inr (tame_of_few (h1.preimage continuous_val)
      ((few_of_tendsto hx N).mono (image_preimage_subset _ _))))
  have hanti : ∀ M N, M ≤ N → T N ⊆ T M := fun M N h ↦
    preimage_mono (union_subset_union_left _ (image_mono (Ici_subset_Ici.2 h)))
  obtain ⟨y, hyK, hy⟩ := hK.inter_iInter_nonempty T hc fun F ↦ by
    obtain ⟨y, hy, hyu⟩ := hu (F.sup id)
    refine ⟨y, hy, mem_iInter₂.2 fun N hN ↦ hanti N _ (Finset.le_sup (f := id) hN) ?_⟩
    exact .inl ⟨_, mem_Ici.2 le_rfl, hyu.symm⟩
  have hne : val y ≠ x := fun h ↦ hxK ⟨y, hyK, h⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hx.eventually (isOpen_compl_singleton.mem_nhds hne.symm))
  rcases mem_iInter.1 hy N with ⟨n, hn, h⟩ | h
  · exact hN n hn h
  · exact hne h

/-- Compact sets of the coarse space are closed in the Cantor group. -/
public theorem isClosed_image_of_isCompact {K : Set W} (hK : IsCompact K) :
    IsClosed (val '' K) := by
  refine IsSeqClosed.isClosed fun u x hu hx ↦ limit_mem hK hu hx

public theorem not_compactSpace : ¬CompactSpace W := by
  intro h
  have h1 := (isClosed_image_of_isCompact (isCompact_univ (X := W))).isOpen_compl
  have h0 : (0 : C) ∈ (val '' (univ : Set W))ᶜ := by rintro ⟨x, -, hx⟩; exact val_ne x hx
  obtain ⟨n, hn⟩ := exists_cyl_subset h1 h0
  let x : C := fun k ↦ if k = n then 1 else 0
  have hx : x ≠ 0 := fun h ↦ by
    have h2 : x n = 1 := ite_eq_left rfl
    exact one_ne_zero (h2.symm.trans (congrFun h n))
  exact hn (show x ∈ cyl n 0 from fun k hk ↦ ite_eq_right hk.ne) ⟨(⟨x, hx⟩ : Y), trivial, rfl⟩

private theorem not_countable_cyl (n : ℕ) (a : C) : ¬(cyl n a).Countable := by
  intro h
  let f : C → C := fun x i ↦ if i < n then a i else x (i - n)
  have hf : Injective f := fun x y hxy ↦ funext fun i ↦ by
    have h1 := congrFun hxy (i + n)
    simpa [f] using h1
  have h3 : univ ⊆ f ⁻¹' cyl n a := fun x _ k hk ↦ ite_eq_left hk
  have h1 : (univ : Set C).Countable := (h.preimage hf).mono h3
  have h2 := h1.le_aleph0
  rw [Cardinal.mk_univ, mk_C] at h2
  exact h2.not_gt Cardinal.aleph0_lt_continuum

/-- The homeomorphism group of a homogeneous uncountable space is uncountable. -/
public theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup W := by
  intro h
  have := h.out
  obtain ⟨o, -, -⟩ := exists_pair_ne W
  have h1 : Surjective fun h : W ≃ₜ W ↦ h o := fun a ↦ HomogeneousSpace.out o a
  exact not_countable_iff.2 inferInstance h1.countable

public instance separableSpace : SeparableSpace W := by
  have : SeparableSpace C := inferInstanceAs (SeparableSpace (ℕ → ZMod 2))
  have : SeparableSpace Y := isOpenEmbedding_val.separableSpace
  have h : Surjective toW := fun x ↦ ⟨x, rfl⟩
  exact h.denseRange.separableSpace continuous_toW

public instance stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace W := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x₁ y₁
  have h1 : f x₂ ≠ y₁ := fun h ↦ hx (f.injective (hf.trans h.symm))
  obtain ⟨g, hg, hg'⟩ := exists_swap (isOpen_compl_singleton (x := y₁)) (a := f x₂) (b := y₂) h1
    hy.symm
  refine ⟨f.trans g, ?_, hg⟩
  change g (f x₁) = y₁
  rw [hf]
  exact hg' _ fun h ↦ h rfl

private theorem not_discrete : ¬DiscreteTopology W := fun _ ↦ not_t2 inferInstance

public theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace W :=
  fun _ ↦ not_discrete HomeoGroups.separable_t1_cdh_torsion_discrete

/-! ### Inversion -/

/-- Exchange of two points inside a set that is open in the punctured Cantor group. -/
private theorem exists_fine_swap {U : Set Y} (hU : IsOpen U) {a b : W} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ σ : W ≃ₜ W, σ a = b ∧ ∀ x ∉ U, σ x = x := by
  obtain ⟨g, hg, hab, hx⟩ := exists_exchange (isOpenEmbedding_val.isOpenMap _ hU)
    (by rintro ⟨x, -, hx⟩; exact val_ne x hx) (mem_image_of_mem val ha) (mem_image_of_mem val hb)
  obtain ⟨σ, hσ⟩ := exists_homeo hg
  refine ⟨σ, val_injective ((hσ a).trans hab), fun x hxU ↦ val_injective ((hσ x).trans (hx _ ?_))⟩
  exact fun h ↦ hxU (val_injective.mem_set_image.1 h)

private theorem maps_of_fixes {σ : W ≃ₜ W} {U : Set W}
    (h : ∀ x ∉ U, σ x = x) {x : W} (hx : x ∈ U) : σ x ∈ U := by
  by_contra hn
  exact hn ((σ.injective (h _ hn)).symm ▸ hx)

/-- A homeomorphism carrying a point `e` to a point of a given uncountable set, which is near the
identity with respect to the tame set `F` and the cylinder of length `n` about `e`. -/
private theorem exists_cycle (e : W) {K : Set W} (hK : ¬K.Countable) {F : Set W} (hF : Tame F)
    (n : ℕ) : ∃ h : W ≃ₜ W, h e ∈ K ∧ ∀ F' ⊆ F, ∀ x ∉ F',
      (val x ∉ cyl n (val e) ∨ ∀ y ∈ F', val y ∉ cyl n (val e)) → h x ∉ F' := by
  let M : Set Y := val ⁻¹' cyl n (val e)
  have hM : IsOpen M := (isClopen_cyl _ _).isOpen.preimage continuous_val
  have hMc : ¬M.Countable := fun h ↦ not_countable_cyl n (val e) <|
    ((h.image val).union (countable_singleton 0)).mono fun x hx ↦ by
      by_cases hx0 : x = 0
      · exact .inr hx0
      · exact .inl ⟨⟨x, hx0⟩, hx, rfl⟩
  obtain ⟨z, hzM, hzF⟩ := not_subset.1 fun h ↦ hMc (hF.countable.mono h)
  obtain ⟨k, hkK, hkF⟩ := not_subset.1 fun h ↦ hK (hF.countable.mono h)
  obtain ⟨σ, hσ, hσ'⟩ := exists_fine_swap hM (a := e) (b := z) (mem_cyl _ _) hzM
  obtain ⟨τ, hτ, hτ'⟩ := exists_fine_swap hF.1.isOpen_compl (a := z) (b := k) hzF hkF
  refine ⟨σ.trans τ, ?_, fun F' hFF x hxF h ↦ ?_⟩
  · change τ (σ e) ∈ K
    rwa [hσ, hτ]
  change τ (σ x) ∉ F'
  have h1 : σ x ∉ F' := by
    by_cases hx : x ∈ M
    · exact fun h2 ↦ h.elim (fun h ↦ h hx) fun h ↦ h _ h2 (maps_of_fixes hσ' hx)
    · rwa [hσ' x hx]
  by_cases hx : σ x ∈ F
  · rwa [hτ' _ fun h ↦ h hx]
  · exact fun h2 ↦ maps_of_fixes hτ' hx (hFF h2)

/-- Inversion of homeomorphisms is not continuous in the compact-open topology. -/
public theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup W := by
  intro hc
  let : TopologicalSpace (W ≃ₜ W) := compactOpenHomeoTopology W
  have hi₀ : Topology.IsInducing (Homeomorph.toContinuousMap : (W ≃ₜ W) → C(W, W)) := ⟨rfl⟩
  obtain ⟨e, e', hee⟩ := exists_pair_ne W
  -- a compact uncountable set that does not contain `e`
  have hO : IsOpen ({0} ∪ {val e} : Set C)ᶜ :=
    (isClosed_singleton.union isClosed_singleton).isOpen_compl
  obtain ⟨m, hm⟩ := exists_cyl_subset hO (a := val e') (by
    rintro (h | h)
    · exact val_ne _ h
    · exact hee (val_injective h).symm)
  let K : Set Y := val ⁻¹' cyl m (val e')
  have hKW : IsCompact (X := W) K := by
    have h1 : IsCompact K :=
      isOpenEmbedding_val.isInducing.isCompact_preimage' (isClopen_cyl _ _).isClosed.isCompact
        fun x hx ↦ ⟨⟨x, fun h ↦ hm hx (.inl h)⟩, rfl⟩
    have h2 := h1.image continuous_toW
    rwa [show toW '' K = K from image_id K] at h2
  have hcK : cyl m (val e') ⊆ val '' K := fun x hx ↦ ⟨⟨x, fun h ↦ hm hx (.inl h)⟩, hx, rfl⟩
  have hKc : ¬K.Countable := fun h ↦ not_countable_cyl m (val e') ((h.image val).mono hcK)
  have heK : e ∉ K := fun h ↦ hm h (.inr rfl)
  let I := {F : Set W // Tame F} × ℕ
  have : Nonempty {F : Set W // Tame F} :=
    ⟨⟨∅, tame_of_few isClosed_empty (few_of_finite (finite_empty.image val))⟩⟩
  have : Nonempty I := inferInstanceAs (Nonempty ({F : Set W // Tame F} × ℕ))
  have : IsDirectedOrder I := ⟨fun i j ↦
    ⟨(⟨i.1.val ∪ j.1.val, i.1.property.union j.1.property⟩, max i.2 j.2),
      ⟨subset_union_left, le_max_left _ _⟩, ⟨subset_union_right, le_max_right _ _⟩⟩⟩
  choose f hfK hf using fun i : I ↦ exists_cycle e hKc i.1.property i.2
  have hlim : Tendsto f atTop (𝓝 (Homeomorph.refl W)) := by
    apply hi₀.tendsto_nhds_iff.2
    refine ContinuousMap.tendsto_nhds_compactOpen.2 fun L hL U hU hLU ↦ ?_
    rcases isClosed_iff.1 hU.isClosed_compl with hUc | hUc
    · refine Eventually.of_forall fun _ x hx ↦ ?_
      exact (notMem_empty x ((compl_univ_iff.1 hUc) ▸ hLU hx)).elim
    -- a cylinder about `e` that avoids the complement of `U` or the compact set
    have key : ∃ n, (∀ y ∈ Uᶜ, val y ∉ cyl n (val e)) ∨ ∀ x ∈ L, val x ∉ cyl n (val e) := by
      by_cases he : e ∈ U
      · obtain ⟨n, hn⟩ := exists_cyl_subset (isOpen_image hU) (mem_image_of_mem val he)
        exact ⟨n, .inl fun x hx hxn ↦ hx (val_injective.mem_set_image.1 (hn hxn))⟩
      · have h1 : val e ∈ (val '' L)ᶜ := fun h ↦ he (hLU (val_injective.mem_set_image.1 h))
        obtain ⟨n, hn⟩ := exists_cyl_subset (isClosed_image_of_isCompact hL).isOpen_compl h1
        exact ⟨n, .inr fun x hx hxn ↦ hn hxn (mem_image_of_mem _ hx)⟩
    obtain ⟨n, hn⟩ := key
    filter_upwards [eventually_ge_atTop ((⟨Uᶜ, hUc⟩, n) : I)] with i hi x hx
    have hcyl : cyl i.2 (val e) ⊆ cyl n (val e) := cyl_anti hi.2 (mem_cyl _ _)
    refine notMem_compl_iff.1 (hf i Uᶜ hi.1 x (notMem_compl_iff.2 (hLU hx)) ?_)
    exact hn.symm.imp (fun h h1 ↦ h x hx (hcyl h1)) fun h y hy h1 ↦ h y hy (hcyl h1)
  have hlim' := hi₀.tendsto_nhds_iff.1
    ((hc.continuous_symm.tendsto (Homeomorph.refl W)).comp hlim)
  obtain ⟨i, hi⟩ := (ContinuousMap.tendsto_nhds_compactOpen.1 hlim' K hKW {e}ᶜ
    isOpen_compl_singleton fun x hx h ↦ heK (show e ∈ K from h ▸ hx)).exists
  exact hi (hfK i) ((f i).symm_apply_apply e)

/-! ### The square -/

/-- A homeomorphism of the square that fixes a row and a column is the identity. -/
private theorem eq_of_fixes (h : Q ≃ₜ Q) (p : W) (h1 : ∀ a, h (a, p) = (a, p))
    (h2 : ∀ a, h (p, a) = (p, a)) (z : Q) : h z = z := by
  rcases cases_homeo h with ⟨φ, ψ, hh⟩ | ⟨φ, ψ, hh⟩
  · rw [hh]
    have h3 : φ z.1 = z.1 := congrArg Prod.fst ((hh (z.1, p)).symm.trans (h1 z.1))
    have h4 : ψ z.2 = z.2 := congrArg Prod.snd ((hh (p, z.2)).symm.trans (h2 z.2))
    rw [h3, h4]
  · obtain ⟨a, b, hab⟩ := exists_pair_ne W
    have h3 : ∀ a, φ p = a := fun a ↦ congrArg Prod.snd ((hh (p, a)).symm.trans (h2 a))
    exact (hab ((h3 a).symm.trans (h3 b))).elim

public theorem not_stronglyLocallyHomogeneousSpace_Q : ¬StronglyLocallyHomogeneousSpace Q := by
  intro h
  obtain ⟨a, p, hab⟩ := exists_pair_ne W
  have hO : IsOpen (({p}ᶜ : Set W) ×ˢ ({p}ᶜ : Set W)) :=
    isOpen_compl_singleton.prod isOpen_compl_singleton
  obtain ⟨V, hV, haV, hVO, hV'⟩ := h.out (a, a) _ hO ⟨hab, hab⟩
  have h1 : V ⊆ {(a, a)} := fun y hy ↦ by
    obtain ⟨f, hf, hf'⟩ := hV' _ haV _ hy
    have h2 := eq_of_fixes f p (fun b ↦ hf' _ fun h ↦ (hVO h).2 rfl)
      (fun b ↦ hf' _ fun h ↦ (hVO h).1 rfl) (a, a)
    exact hf.symm.trans h2
  have h2 : IsOpen ({a} : Set W) := by
    have h3 : (fun x : W ↦ (x, a)) ⁻¹' V = {a} := by
      ext x
      exact ⟨fun h ↦ congrArg Prod.fst (h1 h), fun h ↦ by rw [show x = a from h]; exact haV⟩
    exact h3 ▸ hV.preimage (by fun_prop)
  refine not_discrete (discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_)
  obtain ⟨f, hf⟩ := HomogeneousSpace.out a x
  rw [← hf, ← image_singleton]
  exact f.isOpenMap _ h2

end TopologyByExample.TamePieces
