/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.Kernel
import TopologyByExample.Spaces.MADPsiSpace
import TopologyByExample.Spaces.SigmaProductCantorCube
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins

/-!
# Convergent sequences in compact subsets are not a three-space property

A family `𝒯` of sets of natural numbers gives a compactification `Space 𝒯` of the discrete space
of natural numbers: the closure of the points `n ↦ (χ, n)`, where `χ` records which members of `𝒯`
contain `n`. In the free abelian topological group of this compact space, the elements of
coefficient sum zero that are supported by the remainder form a closed subgroup with countable
quotient, and the compact subsets of this subgroup are continuous images of closed subsets of
finite powers of the remainder.

* If `𝒯` is an infinite maximal almost disjoint family, the finite powers of the remainder are
  Fréchet–Urysohn, and the space itself is not. This answers TBE-OP-2383.
* If `𝒯` is a maximal family such that any two members are almost disjoint or comparable modulo
  finite sets, the remainder is sequentially compact, and the space itself is not. This answers
  TBE-OP-2823.

Both questions come from *Topological Groups and Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ThreeSpace

open ThreeSpaceKernel Solutions.SigmaProductCantorCube

/-! ### The compact space of a family of sets -/

/-- The point of the product that belongs to the number `n`. -/
private noncomputable def pt (𝒯 : Set (Set ℕ)) (n : ℕ) : (𝒯 → Bool) × OnePoint ℕ :=
  open Classical in (fun t ↦ decide (n ∈ t.val), (n : OnePoint ℕ))

/-- The closure of the natural numbers. -/
private abbrev Space (𝒯 : Set (Set ℕ)) : Type := ↥(closure (range (pt 𝒯)))

variable {𝒯 : Set (Set ℕ)}

private instance : TotallySeparatedSpace (OnePoint ℕ) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  have hc : ∀ n : ℕ, IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := fun n ↦
    ⟨isClosed_singleton, by
      simpa using OnePoint.isOpenMap_coe {n} (isOpen_discrete _)⟩
  induction x using OnePoint.rec with
  | coe n => exact ⟨{(n : OnePoint ℕ)}, hc n, rfl, fun h ↦ hxy h.symm⟩
  | infty =>
    induction y using OnePoint.rec with
    | coe n => exact ⟨{(n : OnePoint ℕ)}ᶜ, (hc n).compl, hxy, fun h ↦ h rfl⟩
    | infty => exact absurd rfl hxy

private theorem isOpen_coe (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  simpa using OnePoint.isOpenMap_coe {n} (isOpen_discrete _)

private instance : CompactSpace (Space 𝒯) :=
  isCompact_iff_compactSpace.1 isClosed_closure.isCompact

private noncomputable def nat (𝒯 : Set (Set ℕ)) (n : ℕ) : Space 𝒯 :=
  ⟨pt 𝒯 n, subset_closure (mem_range_self n)⟩

/-- The remainder. -/
private def rem (𝒯 : Set (Set ℕ)) : Set (Space 𝒯) := {x | x.val.2 = OnePoint.infty}

private theorem continuous_val : Continuous (Subtype.val : Space 𝒯 → (𝒯 → Bool) × OnePoint ℕ) :=
  continuous_subtypeVal

private theorem isClosed_rem : IsClosed (rem 𝒯) :=
  isClosed_singleton.preimage (continuous_snd.comp continuous_val)

private theorem eq_nat {x : Space 𝒯} {n : ℕ} (h : x.val.2 = (n : OnePoint ℕ)) : x = nat 𝒯 n := by
  have ho : IsOpen {y : (𝒯 → Bool) × OnePoint ℕ | y.2 = (n : OnePoint ℕ)} :=
    (isOpen_coe n).preimage continuous_snd
  by_contra hne
  have hne' : x.val ≠ pt 𝒯 n := fun h ↦ hne (Subtype.ext h)
  obtain ⟨_, ⟨h1, h2⟩, m, rfl⟩ := mem_closure_iff.1 x.property _
    (ho.inter (isClosed_singleton (x := pt 𝒯 n)).isOpen_compl) ⟨h, hne'⟩
  have : m = n := OnePoint.coe_injective h1
  exact h2 (this ▸ rfl)

private theorem isOpen_singleton {x : Space 𝒯} (hx : x ∉ rem 𝒯) : IsOpen ({x} : Set (Space 𝒯)) := by
  obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.1 hx
  have : ({x} : Set (Space 𝒯)) = {y | y.val.2 = (n : OnePoint ℕ)} := by
    ext y
    exact ⟨fun h ↦ (congrArg (fun y : Space 𝒯 ↦ y.val.2) h).trans hn.symm,
      fun h ↦ (eq_nat h).trans (eq_nat hn.symm).symm⟩
  rw [this]
  exact (isOpen_coe n).preimage (continuous_snd.comp continuous_val)

private theorem countable_compl : (rem 𝒯)ᶜ.Countable := by
  refine (countable_range (nat 𝒯)).mono fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.1 hx
  exact ⟨n, (eq_nat hn.symm).symm⟩

/-- A point of the remainder is approximated on finitely many members of the family by arbitrarily
large numbers. -/
private theorem exists_agree {x : Space 𝒯} (hx : x ∈ rem 𝒯) (F : Finset 𝒯) (N : ℕ) :
    ∃ n, N < n ∧ ∀ t ∈ F, (x.val.1 t = true ↔ n ∈ t.val) := by
  have h1 : IsOpen {y : (𝒯 → Bool) × OnePoint ℕ | ∀ t ∈ F, y.1 t = x.val.1 t} := by
    have : {y : (𝒯 → Bool) × OnePoint ℕ | ∀ t ∈ F, y.1 t = x.val.1 t} =
        ⋂ t ∈ F, {y | y.1 t = x.val.1 t} := by ext; simp
    rw [this]
    exact isOpen_biInter_finset fun t _ ↦ (isOpen_discrete {x.val.1 t}).preimage
      (f := fun y : (𝒯 → Bool) × OnePoint ℕ ↦ y.1 t) ((continuous_apply t).comp continuous_fst)
  have h2 : IsOpen {y : (𝒯 → Bool) × OnePoint ℕ | y.2 ∉ ((↑) : ℕ → OnePoint ℕ) '' Iic N} :=
    ((((finite_Iic N).image _).isClosed).isOpen_compl).preimage continuous_snd
  obtain ⟨_, ⟨h3, h4⟩, n, rfl⟩ := mem_closure_iff.1 x.property _ (h1.inter h2)
    ⟨fun _ _ ↦ rfl, by
      rintro ⟨m, -, hm⟩
      exact OnePoint.coe_ne_infty m (hm.trans hx)⟩
  refine ⟨n, not_le.1 fun h ↦ h4 ⟨n, h, rfl⟩, fun t ht ↦ ?_⟩
  rw [← h3 t ht]
  simp [pt]

private theorem exists_rem (𝒯 : Set (Set ℕ)) : ∃ x, x ∈ rem 𝒯 := by
  obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (map (nat 𝒯) atTop)
  refine ⟨x, by_contra fun h ↦ ?_⟩
  have hx' : MapClusterPt x atTop (nat 𝒯) := hx
  have h1 := hx'.frequently ((isOpen_singleton h).mem_nhds rfl)
  obtain ⟨n, hn, -⟩ := (h1.and_eventually (eventually_gt_atTop 0)).exists
  obtain ⟨m, hm, hmn⟩ := (h1.and_eventually (eventually_gt_atTop n)).exists
  have : nat 𝒯 n = nat 𝒯 m := (mem_singleton_iff.1 hn).trans (mem_singleton_iff.1 hm).symm
  exact hmn.ne (OnePoint.coe_injective (congrArg (fun y : Space 𝒯 ↦ y.val.2) this))

/-! ### The groups -/

/-- The scheme of the counterexamples: `P` is a property of compact spaces. -/
private theorem counterexample (𝒯 : Set (Set ℕ)) (P : ∀ (X : Type) [TopologicalSpace X], Prop)
    (hP : ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
      [SecondCountableTopology X], P X)
    (hrem : ∀ (m : ℕ) (D : Set (Fin m → rem 𝒯 × rem 𝒯)) (Y : Type) [TopologicalSpace Y]
      [T2Space Y], IsClosed D → ∀ f : D → Y, Continuous f → Surjective f → P Y)
    (hK : ∀ (Y : Type) [TopologicalSpace Y], (Space 𝒯 ≃ₜ Y) → ¬ P Y)
    (h : ∀ (G Q : Type) [Group G] [Group Q] [TopologicalSpace G] [TopologicalSpace Q]
      (N : Subgroup G) (q : G →* Q),
      IsTopologicalGroup G → T2Space G → IsClosed (N : Set G) →
      ArhangelskiiTkachenkoGroups2.IsNormalSubgroup N →
      ArhangelskiiTkachenkoGroups2.IsQuotientGroupMap N q →
      (∀ K : Set (N : Set G), IsCompact K → P K) → (∀ K : Set Q, IsCompact K → P K) →
      ∀ K : Set G, IsCompact K → P K) : False := by
  have hcl : IsClosed (kernel (rem 𝒯) : Set (FreeAbelianTopGroup (Space 𝒯))) :=
    isClosed_kernel fun x hx ↦ isOpen_singleton hx
  have hcount := countable_quotient (countable_compl (𝒯 := 𝒯))
  obtain ⟨l, hl⟩ := exists_rem 𝒯
  have : T2Space (FreeAbelianTopGroup (Space 𝒯) ⧸ kernel (rem 𝒯)) := inferInstance
  have key := h (FreeAbelianTopGroup (Space 𝒯)) (FreeAbelianTopGroup (Space 𝒯) ⧸ kernel (rem 𝒯))
    (kernel (rem 𝒯)) (QuotientGroup.mk' _) inferInstance inferInstance hcl
    (fun g x hx ↦ by rwa [mul_comm g, mul_inv_cancel_right]) ⟨inferInstance, inferInstance,
      continuous_quot_mk,
      QuotientGroup.isOpenMap_coe, QuotientGroup.mk'_surjective _,
      fun g ↦ QuotientGroup.eq_one_iff g⟩ (fun C hC ↦ ?_) (fun C hC ↦ ?_)
        (range FreeAbelianTopGroup.ι)
    (isCompact_range FreeAbelianTopGroup.continuous_ι)
  · exact hK _ (FreeAbelianTopGroup.isEmbedding_ι).toHomeomorph key
  · obtain ⟨m, D, hD, f, hf, hs⟩ := exists_surjection ⟨l, hl⟩ hC
    exact hrem m D C hD f hf hs
  · have := isCompact_iff_compactSpace.1 hC
    have := secondCountable_of_isCompact hC
    exact hP C

/-! ### Fréchet–Urysohn compact sets -/

private theorem eq_of_mem {x : Space 𝒯} (hx : x ∈ rem 𝒯)
    (had : ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, s ≠ t → (s ∩ t).Finite) {s t : 𝒯} (hs : x.val.1 s = true)
    (ht : x.val.1 t = true) : s = t := by
  classical
  by_contra hne
  obtain ⟨N, hN⟩ := (had s s.property t t.property fun h ↦ hne (Subtype.ext h)).bddAbove
  obtain ⟨n, hn, h⟩ := exists_agree hx {s, t} N
  exact hn.not_ge (hN ⟨(h s (by simp)).1 hs, (h t (by simp)).1 ht⟩)

private theorem finite_supp {x : Space 𝒯} (hx : x ∈ rem 𝒯)
    (had : ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, s ≠ t → (s ∩ t).Finite) : {t | x.val.1 t = true}.Finite :=
  Set.Subsingleton.finite fun _ hs _ ht ↦ eq_of_mem hx had hs ht

private theorem frechet_pow (had : ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, s ≠ t → (s ∩ t).Finite) (m : ℕ) :
    FrechetUrysohnSpace (Fin m → rem 𝒯 × rem 𝒯) := by
  let e : (Fin m → rem 𝒯 × rem 𝒯) → SigmaProduct (Fin m × 𝒯 ⊕ Fin m × 𝒯) := fun p ↦
    ⟨Sum.elim (fun i ↦ (p i.1).1.val.val.1 i.2) (fun i ↦ (p i.1).2.val.val.1 i.2), by
      have h1 : ∀ i, {t | (p i).1.val.val.1 t = true}.Finite := fun i ↦ finite_supp
        (p i).1.property had
      have h2 : ∀ i, {t | (p i).2.val.val.1 t = true}.Finite := fun i ↦ finite_supp
        (p i).2.property had
      refine (((finite_iUnion fun i ↦ (h1 i).image fun t ↦ Sum.inl (i, t)).union
        (finite_iUnion fun i ↦ (h2 i).image fun t ↦ Sum.inr (i, t)))).subset ?_
      rintro (⟨i, t⟩ | ⟨i, t⟩) h
      · exact Or.inl (mem_iUnion.2 ⟨i, t, h, rfl⟩)
      · exact Or.inr (mem_iUnion.2 ⟨i, t, h, rfl⟩)⟩
  have hc1 : ∀ i t, Continuous fun p : Fin m → rem 𝒯 × rem 𝒯 ↦ (p i).1.val.val.1 t := fun i t ↦
    (continuous_apply t).comp (continuous_fst.comp (continuous_val.comp (continuous_subtypeVal.comp
      (continuous_fst.comp (continuous_apply i)))))
  have hc2 : ∀ i t, Continuous fun p : Fin m → rem 𝒯 × rem 𝒯 ↦ (p i).2.val.val.1 t := fun i t ↦
    (continuous_apply t).comp (continuous_fst.comp (continuous_val.comp (continuous_subtypeVal.comp
      (continuous_snd.comp (continuous_apply i)))))
  have he : Continuous e := by
    refine Continuous.subtype_mk (continuous_pi ?_) _
    rintro (⟨i, t⟩ | ⟨i, t⟩)
    · exact hc1 i t
    · exact hc2 i t
  have hi : Injective e := by
    intro p q h
    have h' : ∀ j, (e p).val j = (e q).val j := fun j ↦ by rw [h]
    funext i
    refine Prod.ext (Subtype.ext (Subtype.ext (Prod.ext (funext fun t ↦ h' (Sum.inl (i, t))) ?_)))
      (Subtype.ext (Subtype.ext (Prod.ext (funext fun t ↦ h' (Sum.inr (i, t))) ?_)))
    · exact (p i).1.property.trans (q i).1.property.symm
    · exact (p i).2.property.trans (q i).2.property.symm
  have : CompactSpace (rem 𝒯) := isCompact_iff_compactSpace.1 isClosed_rem.isCompact
  have : T2Space (SigmaProduct (Fin m × 𝒯 ⊕ Fin m × 𝒯)) := inferInstance
  exact (he.isClosedEmbedding hi).isInducing.frechetUrysohnSpace

/-- What convergence of natural numbers means on a member of the family. -/
private theorem eventually_iff {u : ℕ → ℕ} {x : Space 𝒯} (h : Tendsto (nat 𝒯 ∘ u) atTop (𝓝 x))
    (t : 𝒯) : ∀ᶠ i in atTop, (u i ∈ t.val ↔ x.val.1 t = true) := by
  have h1 : Tendsto (fun i ↦ (nat 𝒯 (u i)).val.1 t) atTop (𝓝 (x.val.1 t)) :=
    (((continuous_apply t).comp (continuous_fst.comp continuous_val)).tendsto x).comp h
  rw [nhds_discrete, tendsto_pure] at h1
  filter_upwards [h1] with i hi
  rw [← hi]
  simp [nat, pt]

private theorem tendsto_of_rem {u : ℕ → ℕ} {x : Space 𝒯} (hx : x ∈ rem 𝒯)
    (h : Tendsto (nat 𝒯 ∘ u) atTop (𝓝 x)) : Tendsto u atTop atTop := by
  refine tendsto_atTop.2 fun N ↦ ?_
  have ho : IsOpen {y : Space 𝒯 | y.val.2 ∉ ((↑) : ℕ → OnePoint ℕ) '' Iio N} :=
    ((((finite_Iio N).image _).isClosed).isOpen_compl).preimage
      (continuous_snd.comp continuous_val)
  filter_upwards [h (ho.mem_nhds (by
    rintro ⟨m, -, hm⟩
    exact OnePoint.coe_ne_infty m (hm.trans hx)))] with i hi
  exact not_lt.1 fun hlt ↦ hi ⟨u i, hlt, rfl⟩

private theorem not_frechet (hinf : 𝒯.Infinite)
    (had : ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, s ≠ t → (s ∩ t).Finite) (hi : ∀ s ∈ 𝒯, s.Infinite)
    (hmax : ∀ B : Set ℕ, B.Infinite → ∃ t ∈ 𝒯, (t ∩ B).Infinite) :
    ¬ FrechetUrysohnSpace (Space 𝒯) := by
  classical
  intro hF
  have hz : ((fun _ ↦ false, OnePoint.infty) : (𝒯 → Bool) × OnePoint ℕ) ∈
      closure (range (pt 𝒯)) := by
    rw [mem_closure_iff]
    intro O hO hzO
    obtain ⟨V, W, hV, hW, hzV, hzW, hVW⟩ := isOpen_prod_iff.1 hO _ _ hzO
    obtain ⟨F, v, hv, hFv⟩ := isOpen_pi_iff.1 hV _ hzV
    have h1 : ∀ᶠ n : ℕ in cofinite, (n : OnePoint ℕ) ∈ W := by
      have := OnePoint.tendsto_coe_infty (X := ℕ)
      rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] at this
      exact this (hW.mem_nhds hzW)
    obtain ⟨t₀, ht₀, hF⟩ := hinf.exists_notMem_finset (F.image Subtype.val)
    have h2 : (⋃ t ∈ F, t₀ ∩ t.val).Finite := F.finite_toSet.biUnion fun t ht ↦
      had _ ht₀ _ t.property fun h ↦ hF (Finset.mem_image.2 ⟨t, ht, h.symm⟩)
    obtain ⟨n, ⟨hn, hn2⟩, hn1⟩ := (((hi _ ht₀).sdiff h2).sdiff h1).nonempty
    refine ⟨pt 𝒯 n, hVW ⟨hFv fun t ht ↦ ?_, not_not.1 hn1⟩, n, rfl⟩
    have : n ∉ t.val := fun h ↦ hn2 (mem_iUnion₂.2 ⟨t, ht, hn, h⟩)
    simpa [pt, this] using (hv t ht).2
  obtain ⟨y, hy, hlim⟩ := hF.closure_subset_seqClosure (range (nat 𝒯))
    (show (⟨_, hz⟩ : Space 𝒯) ∈ closure (range (nat 𝒯)) by
      rw [show range (nat 𝒯) = (Subtype.val : Space 𝒯 → _) ⁻¹' range (pt 𝒯) by
        ext x
        exact ⟨fun ⟨n, h⟩ ↦ ⟨n, congrArg Subtype.val h⟩, fun ⟨n, h⟩ ↦ ⟨n, Subtype.ext h⟩⟩]
      have : IsInducing (Subtype.val : Space 𝒯 → _) := IsInducing.subtypeVal
      rw [this.closure_eq_preimage_closure_image, image_preimage_eq_of_subset
        (by rw [Subtype.range_val]; exact subset_closure)]
      exact hz)
  choose u hu using hy
  have hlim' : Tendsto (nat 𝒯 ∘ u) atTop (𝓝 (⟨_, hz⟩ : Space 𝒯)) := by
    have : nat 𝒯 ∘ u = y := funext hu
    rwa [this]
  have hB : (range u).Infinite :=
    infinite_of_not_bddAbove fun ⟨N, hN⟩ ↦ by
      obtain ⟨i, hi⟩ := ((tendsto_of_rem rfl hlim').eventually_gt_atTop N).exists
      exact hi.not_ge (hN (mem_range_self i))
  obtain ⟨t, ht, htB⟩ := hmax _ hB
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_iff hlim' ⟨t, ht⟩)
  refine htB (((finite_Iio N).image u).subset ?_)
  rintro _ ⟨h1, i, rfl⟩
  refine ⟨i, mem_Iio.2 (not_le.1 fun h ↦ ?_), rfl⟩
  exact Bool.false_ne_true ((hN i h).1 h1)

/-- The property that all compact subsets are Fréchet–Urysohn is not a three-space property. -/
public theorem op2383 :
    ¬ ArhangelskiiTkachenkoGroups2.ThreeSpacePropertyCompactSubsetsFrechetUrysohn := by
  intro h
  have hm := maximal_infiniteMADFamily
  have had : ∀ s ∈ infiniteMADFamily, ∀ t ∈ infiniteMADFamily, s ≠ t → (s ∩ t).Finite :=
    fun s hs t ht hne ↦ hm.finite_inter hs ht hne
  refine counterexample infiniteMADFamily (fun X _ ↦ FrechetUrysohnSpace X)
    (fun X _ _ _ _ ↦ inferInstance) (fun m D Y _ _ hD f hf hs ↦ ?_) (fun Y _ e hY ↦ ?_) h
  · have : CompactSpace (rem infiniteMADFamily) :=
      isCompact_iff_compactSpace.1 isClosed_rem.isCompact
    have : CompactSpace D := isCompact_iff_compactSpace.1 hD.isCompact
    have := frechet_pow had m
    have : FrechetUrysohnSpace D := IsInducing.subtypeVal.frechetUrysohnSpace
    exact CompactHausdorff.frechetUrysohn_of_continuous_surjective_compact_t2 hf hs
  · exact not_frechet infinite_infiniteMADFamily had hm.infinite_members hm.meets_infinite
      e.isInducing.frechetUrysohnSpace

/-! ### Sequentially compact sets -/

private theorem exists_seq {P : ℕ → Prop} {r : ℕ → ℕ → Prop} (hP : ∀ᶠ n in hyperfilter ℕ, P n)
    (hr : ∀ n, P n → ∀ᶠ m in hyperfilter ℕ, r n m) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (∀ k, P (φ k)) ∧ ∀ j k, j < k → r (φ j) (φ k) := by
  obtain ⟨φ, h1, h2⟩ := exists_seq_of_forall_finset_exists P (fun n m ↦ n < m ∧ r n m)
    fun s hs ↦ by
      have h : ∀ᶠ m in hyperfilter ℕ, ∀ n ∈ s, n < m ∧ r n m :=
        (Filter.eventually_all_finset s).2 fun n hn ↦
          (((eventually_gt_atTop n).filter_mono Nat.hyperfilter_le_atTop)).and (hr n (hs n hn))
      exact (hP.and h).exists
  exact ⟨φ, strictMono_nat_of_lt_succ fun k ↦ (h2 _ _ k.lt_succ_self).1, h1,
    fun j k h ↦ (h2 j k h).2⟩

/-- A sequence of paths of a tree has a pointwise convergent subsequence. -/
private theorem exists_path {T : Type} (le : T → T → Prop) (p : ℕ → T → Prop)
    (hchain : ∀ n s t, p n s → p n t → le s t ∨ le t s)
    (hup : ∀ n s t, le t s → p n t → p n s) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ q : T → Prop, ∀ t, ∀ᶠ k in atTop, (p (φ k) t ↔ q t) := by
  let q : T → Prop := fun t ↦ ∀ᶠ n in hyperfilter ℕ, p n t
  have hq : ∀ t, ¬ q t → ∀ᶠ n in hyperfilter ℕ, ¬ p n t := fun t h ↦
    Ultrafilter.eventually_not.2 h
  -- it is enough that a missing point is in at most one member
  have fin : ∀ (φ : ℕ → ℕ) (q' : T → Prop), (∀ t, q' t → ∀ᶠ k in atTop, p (φ k) t) →
      (∀ t, ¬ q' t → ∀ j k, j < k → p (φ j) t → ¬ p (φ k) t) →
      ∀ t, ∀ᶠ k in atTop, (p (φ k) t ↔ q' t) := by
    intro φ q' h1 h2 t
    by_cases ht : q' t
    · filter_upwards [h1 t ht] with k hk using iff_of_true hk ht
    · by_cases h : ∃ j, p (φ j) t
      · obtain ⟨j, hj⟩ := h
        filter_upwards [eventually_gt_atTop j] with k hk using iff_of_false (h2 t ht j k hk hj) ht
      · exact Eventually.of_forall fun k ↦ iff_of_false (fun hk ↦ h ⟨k, hk⟩) ht
  by_cases hA : ∀ᶠ n in hyperfilter ℕ, ∀ᶠ m in hyperfilter ℕ, ∀ t, p n t → (p m t ↔ q t)
  · obtain ⟨φ, hφ, -, hr⟩ := exists_seq hA fun n h ↦ h
    refine ⟨φ, hφ, fun t ↦ ∃ k, p (φ k) t ∧ q t, fin φ _ ?_ ?_⟩
    · rintro t ⟨k, hk, ht⟩
      filter_upwards [eventually_gt_atTop k] with m hm using (hr k m hm t hk).2 ht
    · intro t ht j k hjk hj hk
      exact ht ⟨j, hj, (hr j k hjk t hj).1 hk⟩
  · have hA' := Ultrafilter.eventually_not.2 hA
    obtain ⟨n, hn⟩ := hA'.exists
    have hn' := Ultrafilter.eventually_not.2 hn
    have : ∀ᶠ m in hyperfilter ℕ, (∃ t, p n t ∧ q t ∧ ¬ p m t) ∨ ∃ t, p n t ∧ ¬ q t ∧ p m t := by
      filter_upwards [hn'] with m hm
      push Not at hm
      obtain ⟨t, ht, h | h⟩ := hm
      · exact Or.inr ⟨t, ht, h.2, h.1⟩
      · exact Or.inl ⟨t, ht, h.2, h.1⟩
    rcases Ultrafilter.eventually_or.1 this with h | h
    · obtain ⟨φ, hφ, -, hr⟩ := exists_seq (r := fun m m' ↦ ∃ t, p n t ∧ ¬ p m t ∧ p m' t) h
        fun m ⟨t, h1, h2, h3⟩ ↦ h2.mono fun m' hm' ↦ ⟨t, h1, h3, hm'⟩
      have mono : ∀ j k s, j < k → p n s → p (φ j) s → p (φ k) s := by
        intro j k s hjk hs hj
        obtain ⟨t, h1, h2, h3⟩ := hr j k hjk
        rcases hchain n s t hs h1 with h | h
        · exact absurd (hup _ _ _ h hj) h2
        · exact hup _ _ _ h h3
      refine ⟨φ, hφ, fun t ↦ p n t ∧ ∃ k, p (φ k) t, fin φ _ ?_ ?_⟩
      · rintro t ⟨ht, k, hk⟩
        filter_upwards [eventually_gt_atTop k] with m hm using mono k m t hm ht hk
      · intro t ht j k hjk hj hk
        obtain ⟨s, h1, h2, h3⟩ := hr j k hjk
        rcases hchain _ s t h3 hk with h | h
        · exact ht ⟨hup _ _ _ h h1, k, hk⟩
        · exact h2 (hup _ _ _ h hj)
    · obtain ⟨φ, hφ, -, hr⟩ := exists_seq (r := fun m m' ↦ ∃ t, p n t ∧ p m t ∧ ¬ p m' t) h
        fun m ⟨t, h1, h2, h3⟩ ↦ (hq t h2).mono fun m' hm' ↦ ⟨t, h1, h3, hm'⟩
      have mono : ∀ j k s, j < k → p n s → p (φ k) s → p (φ j) s := by
        intro j k s hjk hs hk
        obtain ⟨t, h1, h2, h3⟩ := hr j k hjk
        rcases hchain n s t hs h1 with h | h
        · exact absurd (hup _ _ _ h hk) h3
        · exact hup _ _ _ h h2
      have key : ∀ t, ¬ p n t → ∀ j k, j < k → p (φ j) t → ¬ p (φ k) t := by
        intro t ht j k hjk hj hk
        obtain ⟨s, h1, h2, h3⟩ := hr j k hjk
        rcases hchain _ s t h2 hj with h | h
        · exact ht (hup _ _ _ h h1)
        · exact h3 (hup _ _ _ h hk)
      refine ⟨φ, hφ, fun t ↦ p n t ∧ ∀ k, p (φ k) t, fun t ↦ ?_⟩
      by_cases ht : p n t
      · by_cases h : ∀ k, p (φ k) t
        · exact Eventually.of_forall fun k ↦ iff_of_true (h k) ⟨ht, h⟩
        · obtain ⟨j, hj⟩ := not_forall.1 h
          filter_upwards [eventually_gt_atTop j] with k hk
          exact iff_of_false (fun h' ↦ hj (mono j k t hk ht h')) fun h' ↦ h h'.2
      · by_cases h : ∃ j, p (φ j) t
        · obtain ⟨j, hj⟩ := h
          filter_upwards [eventually_gt_atTop j] with k hk
          exact iff_of_false (key t ht j k hk hj) fun h ↦ ht h.1
        · exact Eventually.of_forall fun k ↦ iff_of_false (fun hk ↦ h ⟨k, hk⟩) fun h ↦ ht h.1

/-- Any two members are almost disjoint or comparable modulo finite sets. -/
private def Laminar (𝒯 : Set (Set ℕ)) : Prop :=
  ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, (s ∩ t).Finite ∨ (s \ t).Finite ∨ (t \ s).Finite

private theorem seqCompact_rem (hT : Laminar 𝒯) : SeqCompactSpace (rem 𝒯) := by
  classical
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨φ, hφ, q, hq⟩ := exists_path (T := 𝒯) (fun s t ↦ (s.val \ t.val).Finite)
    (fun n t ↦ (x n).val.val.1 t = true)
    (fun n s t hs ht ↦ by
      refine (hT s s.property t t.property).resolve_left fun hfin ↦ ?_
      obtain ⟨N, hN⟩ := hfin.bddAbove
      obtain ⟨m, hm, h⟩ := exists_agree (x n).property {s, t} N
      exact hm.not_ge (hN ⟨(h s (by simp)).1 hs, (h t (by simp)).1 ht⟩))
    (fun n s t hts ht ↦ by
      by_contra hs
      obtain ⟨N, hN⟩ := hts.bddAbove
      obtain ⟨m, hm, h⟩ := exists_agree (x n).property {s, t} N
      exact hm.not_ge (hN ⟨(h t (by simp)).1 ht, fun h' ↦ hs ((h s (by simp)).2 h')⟩))
  let y : (𝒯 → Bool) × OnePoint ℕ := (fun t ↦ decide (q t), OnePoint.infty)
  have hlim : Tendsto (fun k ↦ (x (φ k)).val.val) atTop (𝓝 y) := by
    refine Prod.tendsto_iff _ _ |>.2 ⟨tendsto_pi_nhds.2 fun t ↦ ?_, ?_⟩
    · refine tendsto_nhds_of_eventually_eq ?_
      filter_upwards [hq t] with k hk
      change _ = decide (q t)
      rw [Bool.eq_iff_iff, hk, decide_eq_true_iff]
    · exact tendsto_const_nhds.congr fun k ↦ (x (φ k)).property.symm
  have hy : y ∈ closure (range (pt 𝒯)) :=
    isClosed_closure.mem_of_tendsto hlim (Eventually.of_forall fun k ↦ (x (φ k)).val.property)
  refine ⟨⟨⟨y, hy⟩, rfl⟩, mem_univ _, φ, hφ, ?_⟩
  exact tendsto_subtype_rng.2 (tendsto_subtype_rng.2 hlim)

private theorem seqCompact_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] : SeqCompactSpace (X × Y) := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨a, φ, hφ, h1⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (u n).1
  obtain ⟨b, ψ, hψ, h2⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (u (φ n)).2
  exact ⟨(a, b), trivial, φ ∘ ψ, hφ.comp hψ,
    (Prod.tendsto_iff _ _).2 ⟨h1.comp hψ.tendsto_atTop, h2⟩⟩

private theorem seqCompact_of_surjective {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    SeqCompactSpace Y :=
  ⟨hs.range_eq ▸ IsSeqCompact.range hf.seqContinuous⟩

private theorem seqCompact_pow {X : Type} [TopologicalSpace X] [SeqCompactSpace X] (m : ℕ) :
    SeqCompactSpace (Fin m → X) := by
  induction m with
  | zero => infer_instance
  | succ m ih =>
    have := seqCompact_prod (X := X) (Y := Fin m → X)
    refine seqCompact_of_surjective (f := fun p : X × (Fin m → X) ↦
      (Fin.cons p.1 p.2 : Fin (m + 1) → X)) (continuous_pi fun i ↦ ?_)
      fun p ↦ ⟨(p 0, Fin.tail p), Fin.cons_self_tail p⟩
    refine Fin.cases ?_ (fun i ↦ ?_) i
    · simpa using continuous_fst
    · simpa [comp_def] using (continuous_apply i).comp (continuous_snd (X := X))

private theorem exists_halves {A : Set ℕ} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite := by
  have := hA.to_subtype
  let e := Nat.Subtype.orderIsoOfNat A
  have he : ∀ i : ℕ, (e i).val ∈ A := fun i ↦ (e i).property
  have hi : Injective fun i : ℕ ↦ (e i).val := Subtype.val_injective.comp e.injective
  refine ⟨range fun i ↦ (e (2 * i)).val, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact he _
  · exact infinite_range_of_injective fun i j h ↦ by have := hi h; omega
  · refine (infinite_range_of_injective (f := fun i ↦ (e (2 * i + 1)).val)
      fun i j h ↦ by have := hi h; omega).mono ?_
    rintro _ ⟨i, rfl⟩
    refine ⟨he _, ?_⟩
    rintro ⟨j, h⟩
    have := hi h
    omega

/-- There is a laminar family that splits all infinite sets. -/
private theorem exists_laminar : ∃ 𝒯, Laminar 𝒯 ∧
    ∀ A : Set ℕ, A.Infinite → ∃ t ∈ 𝒯, (A ∩ t).Infinite ∧ (A \ t).Infinite := by
  obtain ⟨𝒯, h𝒯⟩ := zorn_subset {𝒯 | Laminar 𝒯} fun c hc hch ↦ by
    refine ⟨⋃₀ c, ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro s ⟨S, hS, hs⟩ t ⟨T, hT, ht⟩
    rcases hch.total hS hT with h | h
    · exact hc hT s (h hs) t ht
    · exact hc hS s hs t (h ht)
  refine ⟨𝒯, h𝒯.prop, fun A hA ↦ ?_⟩
  by_contra! hcon
  obtain ⟨B, hBA, hB, hB'⟩ := exists_halves hA
  have h1 : ∀ t ∈ 𝒯, (B ∩ t).Finite ∨ (B \ t).Finite := fun t ht ↦ by
    by_cases h : (A ∩ t).Infinite
    · exact Or.inr ((hcon t ht h).subset (sdiff_subset_sdiff_left hBA))
    · exact Or.inl ((not_infinite.1 h).subset (inter_subset_inter_left _ hBA))
  have h2 : Laminar (insert B 𝒯) := by
    rintro s (rfl | hs) t (rfl | ht)
    · simp
    · rcases h1 t ht with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · rcases h1 s hs with h | h
      · exact Or.inl (inter_comm _ _ ▸ h)
      · exact Or.inr (Or.inr h)
    · exact h𝒯.prop s hs t ht
  have hBT : B ∈ 𝒯 := h𝒯.le_of_ge h2 (subset_insert _ _) (mem_insert _ _)
  refine hB' (hcon B hBT ?_)
  rwa [inter_eq_self_of_subset_right hBA]

/-- The property that all compact subsets are sequentially compact is not a three-space
property. -/
public theorem op2823 :
    ¬ ArhangelskiiTkachenkoGroups2.ThreeSpacePropertyCompactSubsetsSeqCompact := by
  intro h
  obtain ⟨𝒯, hT, hsplit⟩ := exists_laminar
  refine counterexample 𝒯 (fun X _ ↦ SeqCompactSpace X)
    (fun X _ _ _ _ ↦ inferInstance) (fun m D Y _ _ hD f hf hs ↦ ?_) (fun Y _ e hY ↦ ?_) h
  · have := seqCompact_rem hT
    have := seqCompact_prod (X := rem 𝒯) (Y := rem 𝒯)
    have := seqCompact_pow (X := rem 𝒯 × rem 𝒯) m
    have : SeqCompactSpace D := by
      refine ⟨fun u _ ↦ ?_⟩
      obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (u n).val
      exact ⟨⟨a, hD.mem_of_tendsto ha (Eventually.of_forall fun n ↦ (u (φ n)).property)⟩,
        mem_univ _, φ, hφ, tendsto_subtype_rng.2 ha⟩
    exact seqCompact_of_surjective hf hs
  · have : SeqCompactSpace (Space 𝒯) := seqCompact_of_surjective e.symm.continuous
      e.symm.surjective
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq (nat 𝒯)
    obtain ⟨t, ht, h1, h2⟩ := hsplit (range φ) (infinite_range_of_injective hφ.injective)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_iff hx ⟨t, ht⟩)
    by_cases hxt : x.val.1 ⟨t, ht⟩ = true
    · refine h2 (((finite_Iio N).image φ).subset ?_)
      rintro _ ⟨⟨i, rfl⟩, h3⟩
      exact ⟨i, not_le.1 fun h ↦ h3 ((hN i h).2 hxt), rfl⟩
    · refine h1 (((finite_Iio N).image φ).subset ?_)
      rintro _ ⟨⟨i, rfl⟩, h3⟩
      exact ⟨i, not_le.1 fun h ↦ hxt ((hN i h).1 h3), rfl⟩

end TopologyByExample.OpenProblems.Resolved.ThreeSpace
