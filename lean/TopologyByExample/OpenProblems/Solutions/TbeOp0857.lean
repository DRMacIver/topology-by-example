/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.MADPsiSpace

/-!
# A first-countable Tychonoff space with no embedding into a Fréchet-Urysohn group

The Mrówka-Isbell space `Ψ(𝒜)` of an infinite maximal almost-disjoint family `𝒜` on `ℕ` is
first countable and Tychonoff. We show that it has no topological embedding into a Hausdorff
Fréchet-Urysohn topological group. This refutes the general case of Open Problem 4.7.1 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), as the
catalogue states it (TBE-OP-0857). The compact case of that problem is not addressed.

Suppose `e : Ψ(𝒜) → G` were such an embedding. Write `P A` for the image of the point attached
to `A ∈ 𝒜` and `N n` for the image of the isolated point `n`.

* The group `G` is not discrete, so the Fréchet-Urysohn property gives a sequence `t i → 1`
  with `t i ≠ 1`.
* Choose distinct members `a i` of `𝒜`. The set `S i` of elements `t i * (P (a i))⁻¹ * N n`
  with `n ∈ a i` which differ from `1` has `t i` in its closure. The identity is not in its
  closure, because the image of a basic neighbourhood of the point of `a i` is compact.
* Hence `1` is in the closure of the union of the `S i`, and a sequence
  `g j = t (i j) * (P (a (i j)))⁻¹ * N (n j)` in the union converges to `1`. The second fact
  forces `i j → ∞`, so `(P (a (i j)))⁻¹ * N (n j) → 1`.
* By maximality of `𝒜` the sequence of isolated points `n j` has a cluster point `x` in
  `Ψ(𝒜)`. Along an ultrafilter witnessing this, `P (a (i j))` converges to `e x`, so the
  points attached to the pairwise distinct sets `a (i j)` converge to `x` in `Ψ(𝒜)`. This is
  impossible, since the attached points form a closed discrete set.

The diagonal step is the argument behind the theorem of P. J. Nyikos (*Metrizability and the
Fréchet-Urysohn property in topological groups*, Proc. Amer. Math. Soc. 83 (1981)) that
Fréchet-Urysohn topological groups have Arhangel'skii's property `α₄`. No novelty is claimed
for the observation that this excludes the Mrówka-Isbell space.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0857

open PsiSpace

variable {𝒜 : Set (Set ℕ)} {G : Type*} [Group G] [TopologicalSpace G]

/-- The elements `t * (e (point A))⁻¹ * e (nat n)` with `n ∈ A` which differ from the
identity. -/
def translatedTail (e : PsiSpace 𝒜 → G) (A : 𝒜) (t : G) : Set G :=
  {g | g ≠ 1 ∧ ∃ n ∈ A.val, g = t * (e (point A))⁻¹ * e (nat n)}

/-- A nontrivial translation `t` is a limit of its translated tail. -/
theorem mem_closure_translatedTail [IsTopologicalGroup G] [T1Space G] {e : PsiSpace 𝒜 → G}
    (he : Continuous e) (A : 𝒜) (hA : A.val.Infinite) {t : G} (ht : t ≠ 1) :
    t ∈ closure (translatedTail e A t) := by
  have : Infinite (A.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) :=
    (hA.sdiff (Finset.finite_toSet _)).to_subtype
  have hlim : Tendsto (fun n : (A.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) =>
      t * (e (point A))⁻¹ * e (nat n.val)) cofinite (𝓝 t) := by
    have h := ((he.tendsto (point A)).comp (tendsto_nat_cofinite A ∅)).const_mul
      (t * (e (point A))⁻¹)
    simpa using h
  refine mem_closure_of_tendsto hlim ?_
  filter_upwards [hlim.eventually_ne ht] with n hn
  exact ⟨hn, n.val, n.property.1, rfl⟩

/-- The identity is not a limit of a translated tail with nontrivial translation. -/
theorem one_notMem_closure_translatedTail [IsTopologicalGroup G] [T2Space G]
    {e : PsiSpace 𝒜 → G} (he : IsEmbedding e) (A : 𝒜) {t : G} (ht : t ≠ 1) :
    (1 : G) ∉ closure (translatedTail e A t) := by
  intro h
  obtain ⟨q, hq⟩ : ∃ q : G, q = e (point A) * t⁻¹ := ⟨_, rfl⟩
  let T : Set (PsiSpace 𝒜) := {x | x ∈ basic A ∅ ∧ e x ≠ q}
  have hmaps : MapsTo (fun g => q * g) (translatedTail e A t) (e '' T) := by
    rintro g ⟨hg1, n, hn, rfl⟩
    refine ⟨nat n, ⟨inl_mem_basic_iff.2 ⟨hn, by simp⟩, fun hnq => hg1 ?_⟩, ?_⟩
    · rw [hnq, hq]
      group
    · change e (nat n) = q * (t * (e (point A))⁻¹ * e (nat n))
      rw [hq]
      group
  have hq1 : q ∈ closure (e '' T) := by
    simpa using map_mem_closure (continuous_const_mul q) h hmaps
  have hclosed : IsClosed (e '' basic A ∅) :=
    ((isCompact_basic A ∅).image he.continuous).isClosed
  have hT : T ⊆ basic A ∅ := fun x hx => hx.1
  obtain ⟨x, hxb, hxq⟩ := closure_minimal (image_mono hT) hclosed hq1
  have hxT : x ∈ closure T := by
    rw [he.isInducing.closure_eq_preimage_closure_image, mem_preimage, hxq]
    exact hq1
  cases x with
  | nat m =>
    obtain ⟨y, hy, hyT⟩ := mem_closure_iff.1 hxT _ (isOpen_singleton_nat m) rfl
    rw [mem_singleton_iff] at hy
    subst hy
    exact hyT.2 hxq
  | point B =>
    obtain rfl := inr_mem_basic_iff.1 hxb
    have h2 : e (point B) * t⁻¹ = e (point B) := hq.symm.trans hxq.symm
    exact ht (inv_eq_one.1 (mul_eq_left.1 h2))

/-- A Fréchet-Urysohn group containing a copy of a family space with an infinite member has
a nontrivial sequence converging to the identity. -/
theorem exists_seq_tendsto_one [IsTopologicalGroup G] [FrechetUrysohnSpace G]
    {e : PsiSpace 𝒜 → G} (he : IsEmbedding e) (B : 𝒜) (hB : B.val.Infinite) :
    ∃ t : ℕ → G, Tendsto t atTop (𝓝 1) ∧ ∀ i, t i ≠ 1 := by
  have : Infinite (B.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) :=
    (hB.sdiff (Finset.finite_toSet _)).to_subtype
  have hlim : Tendsto (fun n : (B.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) =>
      (e (point B))⁻¹ * e (nat n.val)) cofinite (𝓝 1) := by
    have h := ((he.continuous.tendsto (point B)).comp (tendsto_nat_cofinite B ∅)).const_mul
      (e (point B))⁻¹
    simpa using h
  have hcl : (1 : G) ∈ closure ({1}ᶜ : Set G) := by
    refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n hn => ?_)
    cases he.injective (inv_mul_eq_one.1 hn)
  obtain ⟨t, ht, htlim⟩ := mem_closure_iff_seq_limit.1 hcl
  exact ⟨t, htlim, ht⟩

/-- In the space of a maximal almost-disjoint family, every sequence of natural-number points
has a cluster point. -/
theorem exists_mapClusterPt_nat (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (n : ℕ → ℕ) :
    ∃ x : PsiSpace 𝒜, MapClusterPt x atTop fun j => (nat (n j) : PsiSpace 𝒜) := by
  by_cases h : ∃ m, ∃ᶠ j in atTop, n j = m
  · obtain ⟨m, hm⟩ := h
    refine ⟨nat m, mapClusterPt_iff_frequently.2 fun s hs => hm.mono fun j hj => ?_⟩
    rw [hj]
    exact mem_of_mem_nhds hs
  · have h' : ∀ m, ∀ᶠ j in atTop, n j ≠ m := fun m => not_frequently.1 fun hm => h ⟨m, hm⟩
    have hcof : ∀ F : Finset ℕ, ∀ᶠ j in atTop, n j ∉ F := fun F => by
      filter_upwards [(eventually_all_finset F).2 fun m _ => h' m] with j hj hmem
      exact hj _ hmem rfl
    have hrange : (range n).Infinite := by
      intro hfin
      obtain ⟨j, hj⟩ := (hcof hfin.toFinset).exists
      exact hj (hfin.mem_toFinset.2 (mem_range_self j))
    obtain ⟨A, hA, hinf⟩ := h𝒜.meets_infinite (range n) hrange
    refine ⟨point ⟨A, hA⟩, mapClusterPt_iff_frequently.2 fun s hs => ?_⟩
    obtain ⟨F, hF⟩ := mem_nhds_point_iff.1 hs
    have hfreq : ∃ᶠ j in atTop, n j ∈ A := by
      intro hev
      obtain ⟨j₀, hj₀⟩ := eventually_atTop.1 hev
      refine hinf (((finite_Iio j₀).image n).subset ?_)
      rintro _ ⟨hmA, j, rfl⟩
      exact ⟨j, not_le.1 fun hle => hj₀ j hle hmA, rfl⟩
    exact (hfreq.and_eventually (hcof F)).mono fun j hj => hF (inl_mem_basic_iff.2 hj)

/-- The space of an infinite maximal almost-disjoint family does not embed in a Hausdorff
Fréchet-Urysohn topological group. -/
theorem not_isEmbedding (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hinf : 𝒜.Infinite)
    [IsTopologicalGroup G] [T2Space G] [FrechetUrysohnSpace G] (e : PsiSpace 𝒜 → G) :
    ¬ IsEmbedding e := by
  intro he
  have : Infinite 𝒜 := hinf.to_subtype
  let a : ℕ ↪ 𝒜 := Infinite.natEmbedding 𝒜
  have hmem (i : ℕ) : (a i).val.Infinite := h𝒜.infinite_members _ (a i).property
  obtain ⟨t, htlim, htne⟩ := exists_seq_tendsto_one he (a 0) (hmem 0)
  -- The identity is a limit of the union of the translated tails.
  have hcl : (1 : G) ∈ closure (⋃ i, translatedTail e (a i) (t i)) :=
    isClosed_closure.mem_of_tendsto htlim (Eventually.of_forall fun i =>
      closure_mono (subset_iUnion (fun i => translatedTail e (a i) (t i)) i)
        (mem_closure_translatedTail he.continuous (a i) (hmem i) (htne i)))
  obtain ⟨g, hgS, hglim⟩ := mem_closure_iff_seq_limit.1 hcl
  simp only [mem_iUnion] at hgS
  choose i hi using hgS
  choose n hnmem hgeq using fun j => (hi j).2
  -- The indices of the tails used tend to infinity.
  have hitop : Tendsto i atTop atTop := by
    refine tendsto_atTop.2 fun b => ?_
    have h1 : ∀ m ∈ Finset.range b, ∀ᶠ j in atTop, i j ≠ m := by
      intro m _
      have hnot := one_notMem_closure_translatedTail he (a m) (htne m)
      filter_upwards [hglim.eventually (isClosed_closure.isOpen_compl.mem_nhds hnot)]
        with j hj hij
      exact hj (subset_closure (hij ▸ hi j))
    filter_upwards [(eventually_all_finset _).2 h1] with j hj
    by_contra hlt
    exact hj (i j) (Finset.mem_range.2 (not_le.1 hlt)) rfl
  have hstar : Tendsto (fun j => (e (point (a (i j))))⁻¹ * e (nat (n j))) atTop (𝓝 1) := by
    have hfun : (fun j => (e (point (a (i j))))⁻¹ * e (nat (n j))) =
        fun j => (t (i j))⁻¹ * g j := by
      funext j
      rw [hgeq j]
      group
    rw [hfun]
    simpa using (htlim.comp hitop).inv.mul hglim
  -- Pass to an ultrafilter along which the natural-number points converge.
  obtain ⟨x, hx⟩ := exists_mapClusterPt_nat h𝒜 n
  obtain ⟨U, hU, hUx⟩ := mapClusterPt_iff_ultrafilter.1 hx
  have hN : Tendsto (fun j => e (nat (n j))) U (𝓝 (e x)) := (he.continuous.tendsto x).comp hUx
  have hP : Tendsto (fun j => e (point (a (i j)))) U (𝓝 (e x)) := by
    have hfun : (fun j => e (point (a (i j)))) =
        fun j => e (nat (n j)) * ((e (point (a (i j))))⁻¹ * e (nat (n j)))⁻¹ := by
      funext j
      group
    rw [hfun]
    simpa using hN.mul (hstar.mono_left hU).inv
  have hPsi : Tendsto (fun j => (point (a (i j)) : PsiSpace 𝒜)) U (𝓝 x) :=
    he.isInducing.tendsto_nhds_iff.2 hP
  cases x with
  | nat m =>
    obtain ⟨j, hj⟩ := (hPsi.eventually ((isOpen_singleton_nat m).mem_nhds rfl)).exists
    cases hj
  | point A =>
    have h1 := hPsi.eventually ((isOpen_basic A ∅).mem_nhds (mem_basic A ∅))
    have hfin : {m | a m = A}.Finite :=
      Set.Subsingleton.finite fun m hm m' hm' => a.injective (hm.trans hm'.symm)
    have h2 : ∀ᶠ m in atTop, a m ≠ A := by
      have := hfin.compl_mem_cofinite
      rwa [Nat.cofinite_eq_atTop] at this
    obtain ⟨j, hj1, hj2⟩ := (h1.and ((hitop.mono_left hU).eventually h2)).exists
    exact hj2 (inr_mem_basic_iff.1 hj1)

/-- **TBE-OP-0857**: not every first-countable Tychonoff space embeds in a Hausdorff
Fréchet-Urysohn topological group. The Mrówka-Isbell space of an infinite maximal
almost-disjoint family is a counterexample. -/
theorem not_at471FirstCountableTychonoffEmbedsInFrechetGroup :
    ¬ ArhangelskiiTkachenkoGroups1.At471FirstCountableTychonoffEmbedsInFrechetGroup := by
  intro h
  obtain ⟨G, _, _, e, _, _, _, he⟩ := h MADPsiSpace inferInstance inferInstance
  exact not_isEmbedding maximal_infiniteMADFamily infinite_infiniteMADFamily e he

end TopologyByExample.OpenProblems.Solutions.TbeOp0857
