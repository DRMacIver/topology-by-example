/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.ConeSpec
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# The Banakh–Ravsky cone topology

Let `I` be a linearly ordered set, `G = I →₀ ℤ`, and `τ` an ordered limit topology on `G`
(`OrderedLimitTopology`). For a nonzero `x : G` call the largest index of its support the *top*
of `x`. The *cone* `S` consists of `0` and of the nonzero `x` whose coefficient at the top is
negative (`cone`). It is closed under addition and `S ∩ (-S) = {0}`.

We refine `τ` to the topology `σ` (`OrderedLimitTopology.sigma`) whose neighbourhoods of a point
`a` are the sets `U ∩ (a + S)` with `U` a `τ`-neighbourhood of `a`
(`OrderedLimitTopology.nhds_sigma`). Then:

* addition is jointly continuous for `σ`, since `S + S ⊆ S`;
* `σ` is Hausdorff, being finer than `τ`;
* `σ` is countably compact: if `s` is an injective sequence, the hypothesis on `τ` gives a
  basis vector `e_i` that is a `τ`-limit of a subsequence of `s` along a free ultrafilter, with
  `i` above every coordinate of `s`; then each `s n - e_i` lies in `S`, so `e_i` is a
  `σ`-accumulation point of the range of `s`;
* negation is not `σ`-continuous: otherwise `{0} = S ∩ (-S)` would be open, so `σ` would be
  discrete, which a countably compact topology on an infinite set cannot be;
* `σ` is not topologically periodic: `e_j + S` is an open neighbourhood of `e_j` containing no
  multiple `n • e_j` with `n ≥ 2`;
* `σ` is not left precompact: no finite set of translates of `S` covers `G`, since `e_i` is
  missed whenever `i` lies above all coordinates of the finitely many translating elements;
* `G × G` is not countably compact: the antidiagonal `{(g, -g)}` is closed, infinite, and
  discrete, because its trace on `(g + S) × (-g + S)` is the single point `(g, -g)`.

Written multiplicatively, `Multiplicative (I →₀ ℤ)` with `σ` therefore answers the
Arhangel'skii–Tkachenko Problems 2.4.1 (both parts), 2.4.3 and 2.4.4 for any ordered limit
topology (`OrderedLimitTopology.at241_para`, `OrderedLimitTopology.not_at241_periodic`,
`OrderedLimitTopology.not_at243`, `OrderedLimitTopology.at244`).

The cone and the topology are those of T. Banakh and A. Ravsky, *On feebly compact paratopological
groups*, Topology Appl. 284 (2020), arXiv:1003.5343, Example 3.22 (the arXiv version was read);
their proof of countable compactness is the argument above. The remaining properties are those
listed after their Problem 3.23 as consequences of not being a topological group (through general
theorems there); here they are verified directly for this example, by the elementary arguments
sketched above, which are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Wallace

namespace ParaCone

variable {I : Type}

/-- A sequence of distinct multiples of a basis vector. -/
noncomputable def seq (j : I) (n : ℕ) : I →₀ ℤ := Finsupp.single j ((n : ℤ) + 1)

theorem seq_injective (j : I) : Injective (seq j) := by
  intro m n h
  have := congrArg (fun x : I →₀ ℤ => x j) h
  simp [seq] at this
  omega

theorem support_seq (j : I) (n : ℕ) : (seq j n).support = {j} :=
  Finsupp.support_single _ (by omega)

variable [LinearOrder I]

/-- The Banakh–Ravsky cone: `0` together with the nonzero `x` whose coefficient at the largest
index of the support is negative. Stated without reference to the support: whenever `x i ≠ 0`
and every coefficient above `i` vanishes, `x i < 0`. -/
def cone : Set (I →₀ ℤ) :=
  {x | ∀ i, x i ≠ 0 → (∀ j, i < j → x j = 0) → x i < 0}

theorem zero_mem_cone : (0 : I →₀ ℤ) ∈ cone := fun _ h _ => (h rfl).elim

/-- A nonzero element has a top coordinate. -/
theorem exists_top {x : I →₀ ℤ} (hx : x ≠ 0) : ∃ i, x i ≠ 0 ∧ ∀ j, i < j → x j = 0 := by
  have hne : x.support.Nonempty := Finsupp.support_nonempty_iff.mpr hx
  refine ⟨x.support.max' hne, Finsupp.mem_support_iff.mp (x.support.max'_mem hne), ?_⟩
  intro j hj
  by_contra h
  exact absurd (x.support.le_max' j (Finsupp.mem_support_iff.mpr h)) (not_le.mpr hj)

theorem add_mem_cone {x y : I →₀ ℤ} (hx : x ∈ cone) (hy : y ∈ cone) : x + y ∈ cone := by
  intro i hi hab
  have key : ∀ j, i < j → x j = 0 ∧ y j = 0 := by
    by_contra! h
    obtain ⟨j, hij, hj⟩ := h
    set F := (x.support ∪ y.support).filter (fun k => i < k) with hF
    have hjF : j ∈ F := by
      simp only [hF, Finset.mem_filter, Finset.mem_union, Finsupp.mem_support_iff]
      exact ⟨by tauto, hij⟩
    obtain ⟨k, hkF, hkmax⟩ := F.exists_max_image id ⟨j, hjF⟩
    simp only [hF, Finset.mem_filter, Finset.mem_union, Finsupp.mem_support_iff] at hkF
    have habk : x k + y k = 0 := by simpa using hab k hkF.2
    have above : ∀ l, k < l → x l = 0 ∧ y l = 0 := by
      intro l hkl
      by_contra! hl
      have hlF : l ∈ F := by
        simp only [hF, Finset.mem_filter, Finset.mem_union, Finsupp.mem_support_iff]
        exact ⟨by tauto, hkF.2.trans hkl⟩
      exact absurd (hkmax l hlF) (not_le.mpr hkl)
    have hxk : x k ≠ 0 := by
      intro h0
      rcases hkF.1 with h | h
      · exact h h0
      · exact h (by omega)
    have hyk : y k ≠ 0 := by omega
    have h1 := hx k hxk fun l hl => (above l hl).1
    have h2 := hy k hyk fun l hl => (above l hl).2
    omega
  have hi' : x i + y i ≠ 0 := by simpa using hi
  have hxi : x i ≤ 0 := by
    by_cases h : x i = 0
    · omega
    · exact (hx i h fun j hj => (key j hj).1).le
  have hyi : y i ≤ 0 := by
    by_cases h : y i = 0
    · omega
    · exact (hy i h fun j hj => (key j hj).2).le
  simp only [Finsupp.coe_add, Pi.add_apply]
  omega

/-- The cone meets its negative only in `0`. -/
theorem eq_zero_of_mem_cone_of_neg_mem {x : I →₀ ℤ} (hx : x ∈ cone) (hnx : -x ∈ cone) :
    x = 0 := by
  by_contra h
  obtain ⟨i, hi, htop⟩ := exists_top h
  have h1 := hx i hi htop
  have h2 := hnx i (by simpa using hi) (fun j hj => by simp [htop j hj])
  simp only [Finsupp.coe_neg, Pi.neg_apply] at h2
  omega

/-- If every coordinate of `y` lies below `i`, then `y - e_i` lies in the cone. -/
theorem sub_single_mem_cone {y : I →₀ ℤ} {i : I} (hy : ∀ j ∈ y.support, j < i) :
    y - Finsupp.single i 1 ∈ cone := by
  have hyi : y i = 0 := Finsupp.notMem_support_iff.mp fun h => lt_irrefl i (hy i h)
  intro k hk habove
  rcases lt_trichotomy k i with hki | rfl | hik
  · have := habove i hki
    simp [hyi] at this
  · simp [hyi]
  · have hk' : y k ≠ 0 := by
      simpa [Finsupp.single_apply, hik.ne] using hk
    exact absurd (hy k (Finsupp.mem_support_iff.mpr hk')) (not_lt.mpr hik.le)

/-- If every coordinate of `g` lies below `i`, then `e_i - g` is not in the cone. -/
theorem single_sub_notMem_cone {g : I →₀ ℤ} {i : I} (hg : ∀ j ∈ g.support, j < i) :
    Finsupp.single i 1 - g ∉ cone := by
  have hgi : g i = 0 := Finsupp.notMem_support_iff.mp fun h => lt_irrefl i (hg i h)
  intro h
  have := h i (by simp [hgi]) fun j hij => by
    have hgj : g j = 0 :=
      Finsupp.notMem_support_iff.mp fun h' => absurd (hg j h') (not_lt.mpr hij.le)
    simp [hij.ne, hgj]
  simp [hgi] at this

/-- `n • e_j - e_j` is not in the cone for `n ≥ 2`. -/
theorem nsmul_single_sub_notMem_cone (j : I) {n : ℕ} (hn : 2 ≤ n) :
    n • Finsupp.single j (1 : ℤ) - Finsupp.single j 1 ∉ cone := by
  intro h
  have := h j (by simp; omega) fun k hk => by simp [hk.ne]
  simp at this
  omega

/-- The translate `a + S` of the cone, written as `{y | y - a ∈ S}`. -/
def shift (a : I →₀ ℤ) : Set (I →₀ ℤ) := {y | y - a ∈ cone}

theorem mem_shift_self (a : I →₀ ℤ) : a ∈ shift a := by
  simpa [shift] using (zero_mem_cone : (0 : I →₀ ℤ) ∈ cone)

theorem shift_subset {a b : I →₀ ℤ} (h : b ∈ shift a) : shift b ⊆ shift a := by
  intro y hy
  have : y - a = (y - b) + (b - a) := by abel
  simp only [shift, mem_ofPred_eq] at h hy ⊢
  rw [this]
  exact add_mem_cone hy h

end ParaCone

open ParaCone

namespace OrderedLimitTopology

variable {I : Type} [LinearOrder I] (L : OrderedLimitTopology I)

include L in
/-- Every index has a larger one. -/
theorem exists_gt (b : I) : ∃ i, b < i := by
  obtain ⟨φ, p, i, -, -, -, hsupp⟩ := L.limit (seq b) (seq_injective b)
  exact ⟨i, hsupp 0 b (by simp [support_seq])⟩

/-- The Banakh–Ravsky topology `σ`: the coarsest topology finer than `τ` in which every
translate of the cone is open. -/
@[instance_reducible]
noncomputable def sigma : TopologicalSpace (I →₀ ℤ) :=
  L.topology ⊓ generateFrom (range shift)

theorem sigma_le : L.sigma ≤ L.topology := inf_le_left

theorem isOpen_shift (a : I →₀ ℤ) : IsOpen[L.sigma] (shift a) :=
  TopologicalSpace.le_def.mp inf_le_right _ (isOpen_generateFrom_of_mem ⟨a, rfl⟩)

theorem isOpen_cone : IsOpen[L.sigma] (cone : Set (I →₀ ℤ)) := by
  simpa [shift] using L.isOpen_shift 0

/-- The `σ`-neighbourhoods of `a` are the `τ`-neighbourhoods of `a` intersected with `a + S`. -/
theorem nhds_sigma (a : I →₀ ℤ) :
    @nhds _ L.sigma a = @nhds _ L.topology a ⊓ 𝓟 (shift a) := by
  rw [sigma, nhds_inf, nhds_generateFrom]
  congr 1
  apply le_antisymm
  · exact iInf₂_le (shift a) ⟨mem_shift_self a, a, rfl⟩
  · refine le_iInf₂ fun s hs => ?_
    obtain ⟨has, b, rfl⟩ := hs
    exact principal_mono.mpr (shift_subset has)

/-- Addition is jointly continuous for `τ`, stated with product filters. -/
theorem tendsto_add_topology (a b : I →₀ ℤ) :
    Tendsto (fun p : (I →₀ ℤ) × (I →₀ ℤ) => p.1 + p.2)
      (@nhds _ L.topology a ×ˢ @nhds _ L.topology b) (@nhds _ L.topology (a + b)) := by
  let := L.topology
  have := L.isTopologicalAddGroup
  rw [← nhds_prod_eq]
  exact tendsto_add

/-- Addition is jointly continuous for `σ`. -/
theorem continuousAdd_sigma : @ContinuousAdd _ L.sigma _ := by
  let := L.sigma
  refine ⟨continuous_iff_continuousAt.mpr ?_⟩
  rintro ⟨a, b⟩
  rw [ContinuousAt, nhds_prod_eq, L.nhds_sigma, L.nhds_sigma, L.nhds_sigma]
  refine tendsto_inf.mpr ⟨?_, ?_⟩
  · exact (L.tendsto_add_topology a b).mono_left (Filter.prod_mono inf_le_left inf_le_left)
  · refine tendsto_principal.mpr ?_
    filter_upwards [prod_mem_prod (mem_inf_of_right (mem_principal_self (shift a)))
      (mem_inf_of_right (mem_principal_self (shift b)))] with p hp
    obtain ⟨h1, h2⟩ := hp
    have : p.1 + p.2 - (a + b) = (p.1 - a) + (p.2 - b) := by abel
    simp only [shift, mem_ofPred_eq] at h1 h2 ⊢
    rw [this]
    exact add_mem_cone h1 h2

/-- `σ` is Hausdorff. -/
theorem t2Space_sigma : @T2Space _ L.sigma :=
  t2Space_antitone L.sigma_le L.t2Space

/-- Every injective sequence has a `σ`-accumulation point (Banakh–Ravsky). -/
theorem exists_accPt (s : ℕ → I →₀ ℤ) (hs : Injective s) :
    ∃ x, @AccPt _ L.sigma x (𝓟 (range s)) := by
  obtain ⟨φ, p, i, -, -, hlim, hsupp⟩ := L.limit s hs
  let := L.sigma
  refine ⟨Finsupp.single i 1, ?_⟩
  unfold AccPt
  rw [nhdsWithin, L.nhds_sigma]
  refine NeBot.mono (Filter.map_neBot (f := (p : Filter ℕ)) (m := s ∘ φ)) ?_
  refine le_inf (le_inf (le_inf hlim ?_) ?_) ?_
  · exact tendsto_principal.mpr (Eventually.of_forall fun n => sub_single_mem_cone (hsupp _))
  · refine tendsto_principal.mpr (Eventually.of_forall fun n => ?_)
    intro h
    have h' : s (φ n) = Finsupp.single i 1 := h
    have := hsupp (φ n) i (by simp [h'])
    exact lt_irrefl i this
  · exact tendsto_principal.mpr (Eventually.of_forall fun n => mem_range_self _)

/-- `σ` is countably compact. -/
theorem countablyCompactSpace_sigma : @CountablyCompactSpace _ L.sigma := by
  let := L.sigma
  have : T2Space (I →₀ ℤ) := L.t2Space_sigma
  refine ⟨isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B _ hB => ?_⟩
  let s : ℕ → I →₀ ℤ := fun n => (hB.natEmbedding B n : I →₀ ℤ)
  have hs : Injective s := Subtype.val_injective.comp (hB.natEmbedding B).injective
  obtain ⟨x, hx⟩ := L.exists_accPt s hs
  refine ⟨x, mem_univ x, hx.mono (principal_mono.mpr ?_)⟩
  rintro _ ⟨n, rfl⟩
  exact (hB.natEmbedding B n).property

/-- Negation is not `σ`-continuous. -/
theorem not_continuous_neg_sigma [Nonempty I] :
    ¬ Continuous[L.sigma, L.sigma] (fun x : I →₀ ℤ => -x) := by
  intro hneg
  let := L.sigma
  have := L.continuousAdd_sigma
  have hopen : ∀ a : I →₀ ℤ, IsOpen ({a} : Set (I →₀ ℤ)) := by
    intro a
    have hc : Continuous fun y : I →₀ ℤ => -y + a := hneg.add continuous_const
    have : ({a} : Set (I →₀ ℤ)) = shift a ∩ (fun y => -y + a) ⁻¹' cone := by
      ext y
      simp only [mem_singleton_iff, shift, mem_inter_iff, mem_ofPred_eq, mem_preimage]
      constructor
      · rintro rfl
        simp [zero_mem_cone]
      · rintro ⟨h1, h2⟩
        have h2' : -(y - a) ∈ cone := by rwa [neg_sub, sub_eq_neg_add]
        exact sub_eq_zero.mp (eq_zero_of_mem_cone_of_neg_mem h1 h2')
    rw [this]
    exact (L.isOpen_shift a).inter (L.isOpen_cone.preimage hc)
  obtain ⟨j⟩ := ‹Nonempty I›
  obtain ⟨x, hx⟩ := L.exists_accPt (seq j) (seq_injective j)
  obtain ⟨y, ⟨hy, -⟩, hyx⟩ := accPt_iff_nhds.mp hx {x} ((hopen x).mem_nhds rfl)
  exact hyx hy

/-- `σ` is not topologically periodic: no `n • e_j` with `n ≥ 2` lies in `e_j + S`. -/
theorem nsmul_notMem_shift (j : I) {n : ℕ} (hn : 2 ≤ n) :
    n • Finsupp.single j (1 : ℤ) ∉ shift (Finsupp.single j 1) :=
  nsmul_single_sub_notMem_cone j hn

include L in
/-- No finite family of translates of the cone covers `I →₀ ℤ`. -/
theorem exists_notMem_add_cone [Nonempty I] (F : Finset (I →₀ ℤ)) :
    ∃ x : I →₀ ℤ, ∀ g ∈ F, x - g ∉ cone := by
  obtain ⟨b, hb⟩ := (F.biUnion fun g => g.support).bddAbove
  obtain ⟨i, hi⟩ := L.exists_gt b
  refine ⟨Finsupp.single i 1, fun g hg => single_sub_notMem_cone fun j hj => ?_⟩
  exact lt_of_le_of_lt (hb (Finset.mem_coe.mpr (Finset.mem_biUnion.mpr ⟨g, hg, hj⟩))) hi

/-- The square of `(I →₀ ℤ, σ)` is not countably compact. -/
theorem not_countablyCompactSpace_prod_sigma [Nonempty I] :
    ¬ @CountablyCompactSpace (_ × _) (@instTopologicalSpaceProd _ _ L.sigma L.sigma) := by
  let := L.sigma
  have := L.continuousAdd_sigma
  have : T2Space (I →₀ ℤ) := L.t2Space_sigma
  intro hcc
  set D : Set ((I →₀ ℤ) × (I →₀ ℤ)) := {p | p.1 + p.2 = 0} with hD
  have hDc : IsClosed D := isClosed_singleton.preimage continuous_add
  obtain ⟨j⟩ := ‹Nonempty I›
  have hinf : D.Infinite := by
    refine infinite_of_injective_forall_mem (f := fun n => (seq j n, -seq j n)) ?_ ?_
    · intro m n h
      exact seq_injective j (congrArg Prod.fst h)
    · intro n
      simp [hD]
  obtain ⟨a, haD, hacc⟩ :=
    isCountablyCompact_iff_infinite_subset_has_accPt.mp hDc.isCountablyCompact D subset_rfl hinf
  have hU : shift a.1 ×ˢ shift a.2 ∈ 𝓝 a :=
    prod_mem_nhds ((L.isOpen_shift a.1).mem_nhds (mem_shift_self _))
      ((L.isOpen_shift a.2).mem_nhds (mem_shift_self _))
  obtain ⟨y, ⟨⟨hy1, hy2⟩, hyD⟩, hya⟩ := accPt_iff_nhds.mp hacc _ hU
  apply hya
  have ha2 : a.2 = -a.1 := eq_neg_of_add_eq_zero_right haD
  have hy2' : y.2 = -y.1 := eq_neg_of_add_eq_zero_right hyD
  have hneg : -(y.1 - a.1) ∈ cone := by
    have : y.2 - a.2 = -(y.1 - a.1) := by rw [ha2, hy2']; abel
    simpa only [shift, mem_ofPred_eq, this] using hy2
  have h1 : y.1 = a.1 := sub_eq_zero.mp (eq_zero_of_mem_cone_of_neg_mem hy1 hneg)
  exact Prod.ext h1 (by rw [ha2, hy2', h1])

/-! ### The multiplicative group and the catalogue statements -/

open OpenProblems.ArhangelskiiTkachenkoGroups1

/-- `Multiplicative (I →₀ ℤ)` with `σ` is a paratopological group. -/
theorem isParatopologicalGroup_sigma :
    @OpenProblems.IsParatopologicalGroup (Multiplicative (I →₀ ℤ)) _ L.sigma :=
  L.continuousAdd_sigma.continuous_add

include L in
/-- Arhangel'skii–Tkachenko Problem 2.4.1, first part: a Hausdorff countably compact
paratopological group that is not a topological group, from any ordered limit topology. -/
theorem at241_para [Nonempty I] :
    At241ZfcHausdorffCountablyCompactParaNotGroup :=
  ⟨Multiplicative (I →₀ ℤ), inferInstance, L.sigma, L.isParatopologicalGroup_sigma,
    L.t2Space_sigma, L.countablyCompactSpace_sigma,
    fun h => L.not_continuous_neg_sigma h.toContinuousInv.continuous_inv⟩

include L in
/-- Arhangel'skii–Tkachenko Problem 2.4.1, second part, answered negatively: the group
`Multiplicative (I →₀ ℤ)` with `σ` is not topologically periodic. -/
theorem not_at241_periodic [Nonempty I] :
    ¬ At241HausdorffCountablyCompactParaTopologicallyPeriodic := by
  intro h
  obtain ⟨j⟩ := ‹Nonempty I›
  obtain ⟨n, hn, hmem⟩ := @h (Multiplicative (I →₀ ℤ)) _ L.sigma L.isParatopologicalGroup_sigma
    L.t2Space_sigma L.countablyCompactSpace_sigma (Multiplicative.ofAdd (Finsupp.single j 1))
    (shift (Finsupp.single j 1)) (L.isOpen_shift _) (mem_shift_self _)
  rw [← ofAdd_nsmul] at hmem
  exact nsmul_notMem_shift j hn hmem

include L in
/-- Arhangel'skii–Tkachenko Problem 2.4.3 (Guran), answered negatively: the group
`Multiplicative (I →₀ ℤ)` with `σ` is not left precompact. -/
theorem not_at243 [Nonempty I] :
    ¬ At243GuranHausdorffCountablyCompactParaPrecompact := by
  intro h
  obtain ⟨F, hF⟩ := @h (Multiplicative (I →₀ ℤ)) _ L.sigma L.isParatopologicalGroup_sigma
    L.t2Space_sigma L.countablyCompactSpace_sigma cone L.isOpen_cone zero_mem_cone
  obtain ⟨x, hx⟩ := L.exists_notMem_add_cone F
  have hmem : Multiplicative.ofAdd x ∈ ⋃ g ∈ F, (fun y => g * y) '' cone := hF ▸ mem_univ _
  simp only [mem_iUnion] at hmem
  obtain ⟨g, hg, u, hu, hgu⟩ := hmem
  have hsum := congrArg Multiplicative.toAdd hgu
  simp only [toAdd_mul, toAdd_ofAdd] at hsum
  apply hx (Multiplicative.toAdd g) hg
  rw [← hsum, add_sub_cancel_left]
  exact hu

include L in
/-- Arhangel'skii–Tkachenko Problem 2.4.4: a Hausdorff countably compact paratopological group
whose square is not countably compact, from any ordered limit topology. -/
theorem at244 [Nonempty I] :
    At244HausdorffCountablyCompactParaNonCountablyCompactSquare :=
  ⟨Multiplicative (I →₀ ℤ), inferInstance, L.sigma, L.isParatopologicalGroup_sigma,
    L.t2Space_sigma, L.countablyCompactSpace_sigma, L.not_countablyCompactSpace_prod_sigma⟩

end OrderedLimitTopology

end TopologyByExample.Wallace
