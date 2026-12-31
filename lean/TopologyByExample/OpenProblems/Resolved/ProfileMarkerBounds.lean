/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileMarkers
import Mathlib.Tactic

/-!
# Strong boundedness for sets of row limits

A bounded subset of the other factor forces a cluster point for any
sequence of open sets meeting it. On suitable infinite parts of the set
of rows, the resulting ultrafilter is realized by a column, refuting
unboundedness. The ordinary endpoints are handled by compact sets.
Bounded sets can only use finitely many of the other points.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

variable {X : Type} [TopologicalSpace X]

private theorem hits [T35Space X] {D : Set X} (h : IsBoundedSubset D)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hd : ∀ n, (U n ∩ D).Nonempty) :
    ∃ x, ∀ V ∈ 𝓝 x, {n | (U n ∩ V).Nonempty}.Infinite := by
  by_contra! hn
  have hl : LocallyFinite U := hn
  choose x hx hD using hd
  choose f hf hx' hf' using fun n ↦
    CompletelyRegularSpace.completely_regular_isOpen (x n) (U n) (ho n) (hx n)
  let g (n : ℕ) (x : X) := (n : ℝ) * (1 - (f n x).val)
  have hc (n) : Continuous (g n) :=
    continuous_const.mul (continuous_const.sub (hf n).subtypeVal)
  have hs : LocallyFinite fun n ↦ support (g n) := by
    apply hl.subset
    intro n y hy
    by_contra hny
    have h1 : f n y = 1 := hf' n hny
    exact hy (by simp [g, h1])
  let G : C(X, ℝ) := ⟨fun y ↦ ∑ᶠ n, g n y, continuous_finsum hc hs⟩
  obtain ⟨R, hr⟩ := h G
  obtain ⟨n, hn⟩ := exists_nat_gt R
  have hn' : g n (x n) = n := by simp [g, hx']
  have hle : g n (x n) ≤ G (x n) :=
    single_le_finsum n (hs.point_finite _) fun i ↦
      mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr (f i (x n)).property.2)
  exact hn.not_ge (hn' ▸ hle.trans ((le_abs_self _).trans (hr _ (hD n))))

private theorem hit_filter [T35Space X] {D : Set X} (h : IsBoundedSubset D)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hd : ∀ n, (U n ∩ D).Nonempty) :
    ∃ x : X, ∃ u : Ultrafilter (ℕ × X), Tendsto Prod.fst (u : Filter (ℕ × X)) atTop ∧
      Tendsto Prod.snd (u : Filter (ℕ × X)) (𝓝 x) ∧ {z | z.2 ∈ U z.1} ∈ u := by
  obtain ⟨x, hx⟩ := hits h U ho hd
  let T := {z : ℕ × X | z.2 ∈ U z.1}
  let F := ((atTop : Filter ℕ) ×ˢ 𝓝 x) ⊓ 𝓟 T
  have hF : NeBot F := by
    apply frequently_mem_iff_neBot.mp
    intro hb
    obtain ⟨S, hs, V, hv, hsub⟩ := mem_prod_iff.mp hb
    obtain ⟨n, hn⟩ := mem_atTop_sets.mp hs
    obtain ⟨m, ⟨y, hy, hy'⟩, hm⟩ := (hx _ hv).exists_gt n
    exact hsub (show (m, y) ∈ S ×ˢ V from ⟨hn m hm.le, hy'⟩) hy
  have hu : (Ultrafilter.of F : Filter (ℕ × X)) ≤ atTop ×ˢ 𝓝 x :=
    (Ultrafilter.of_le F).trans inf_le_left
  exact ⟨x, Ultrafilter.of F, tendsto_fst.mono_left hu, tendsto_snd.mono_left hu,
    (Ultrafilter.of_le F) (mem_inf_of_right (mem_principal.mpr subset_rfl))⟩

namespace System

variable {I : Type} (M : System I)

/-- Every infinite set of rows has an infinite part on which all free
ultrafilters are represented by columns from the prescribed large set. -/
@[expose] public def Rich : Prop :=
  ∀ A : Set ℕ, A.Infinite → ∀ S : ℕ → Set I, (∀ n, S n ∈ M.L n) →
    ∃ C ⊆ A, C.Infinite ∧ ∀ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite → C ∈ p →
      ∃ i, (∀ n, i ∈ S n) ∧ M.p i = p

variable [T35Space X] {D : Set X}

private theorem rows (hr : M.Rich) (hd : IsBoundedSubset D) :
    IsBoundedSubset (range M.row ×ˢ D) := by
  intro f
  by_contra! hn
  have step (k : ℕ) : ∃ n, ∃ x ∈ D, (k : ℝ) < |f (M.row n, x)| := by
    obtain ⟨⟨_, x⟩, ⟨⟨n, rfl⟩, hx⟩, hk⟩ := hn k
    exact ⟨n, x, hx, hk⟩
  choose n x hx hv using step
  have hg (k : ℕ) : ∃ V, IsOpen V ∧ x k ∈ V ∧
      ∀ᶠ i in M.L (n k), ∀ y ∈ V, (k : ℝ) < |f (pt M.filt (i, n k), y)| := by
    have hopen : IsOpen {z | (k : ℝ) < |f z|} :=
      isOpen_lt continuous_const f.continuous.abs
    obtain ⟨W, V, hw, ho, hxw, hxv, hsub⟩ := isOpen_prod_iff.mp hopen _ _ (hv k)
    refine ⟨V, ho, hxv, ?_⟩
    have ht : Tendsto (fun i ↦ pt M.filt (i, n k)) (M.L (n k)) (𝓝 (M.row (n k))) :=
      tendsto_map'_iff.mp (tendsto_pt _)
    exact (ht.eventually (hw.eventually_mem hxw)).mono fun i hi y hy ↦ hsub ⟨hi, hy⟩
  choose V ho hxv hV using hg
  have hf (a : ℕ) : ∀ᶠ k in atTop, n k ≠ a := by
    obtain ⟨b, hb⟩ := hd ⟨fun z ↦ f (M.row a, z), by fun_prop⟩
    obtain ⟨m, hm⟩ := exists_nat_gt b
    filter_upwards [eventually_ge_atTop m] with k hk he
    have hh := hv k
    rw [he] at hh
    exact hh.not_ge ((hb _ (hx k)).trans (hm.le.trans (by exact_mod_cast hk)))
  have hi : (range n).Infinite := by
    intro h
    obtain ⟨k, hk⟩ := ((eventually_all_finite h).mpr fun a _ ↦ hf a).exists
    exact hk (n k) (mem_range_self k) rfl
  let S (a : ℕ) := {i | ∀ k, n k = a → ∀ y ∈ V k, (k : ℝ) < |f (pt M.filt (i, n k), y)|}
  have hs (a) : S a ∈ M.L a := by
    have hfin : {k | n k = a}.Finite := by
      have := hf a
      rw [← Nat.cofinite_eq_atTop] at this
      simpa only [compl_ofPred, ne_eq, not_not] using mem_cofinite.mp this
    apply (eventually_all_finite hfin).mpr
    rintro k (rfl : n k = a)
    exact hV k
  obtain ⟨C, hC, hci, hc⟩ := hr _ hi S hs
  let e (j : ℕ) : ℕ := (hci.natEmbedding _ j).val
  have hei : Injective e := Subtype.val_injective.comp (hci.natEmbedding _).injective
  choose k hk using fun j ↦ hC (show e j ∈ C from (hci.natEmbedding _ j).property)
  have hki : Injective k := fun i j h ↦ hei ((hk i).symm.trans (by rw [h, hk]))
  obtain ⟨y, u, hu, hy, he⟩ := hit_filter hd (fun j ↦ V (k j)) (fun j ↦ ho _) fun j ↦
    ⟨x _, hxv _, hx _⟩
  have he' : Tendsto (e ∘ Prod.fst) (u : Filter (ℕ × X)) cofinite :=
    hei.tendsto_cofinite.comp (by rwa [Nat.cofinite_eq_atTop])
  obtain ⟨i, hi, hp⟩ := hc (u.map (e ∘ Prod.fst)) he'
    (Ultrafilter.mem_map.mpr (univ_mem' fun z ↦ (hci.natEmbedding _ z.1).property))
  let l : M.Endpt := ⟨pure i, .inr ⟨i, rfl⟩⟩
  have hlim : Tendsto (fun z : ℕ × X ↦ (pt M.filt (i, e z.1), z.2))
      (u : Filter (ℕ × X)) (𝓝 (M.dest l, y)) := by
    have hl := M.column_tendsto i
    rw [hp] at hl
    exact (tendsto_map'_iff.mp hl).prodMk_nhds hy
  have hlt := ((f.continuous.abs.tendsto _).comp hlim).eventually
    (gt_mem_nhds (lt_add_one _))
  have htr : Tendsto (fun z : ℕ × X ↦ k z.1) (u : Filter (ℕ × X)) atTop := by
    have hk' := hki.tendsto_cofinite
    rw [Nat.cofinite_eq_atTop] at hk'
    exact hk'.comp hu
  obtain ⟨m, hm⟩ := exists_nat_gt (|f (M.dest l, y)| + 1)
  obtain ⟨z, ⟨hz, ht⟩, hzk⟩ := ((hlt.and he).and (htr.eventually_ge_atTop m)).exists
  have ha := hi (n (k z.1)) (k z.1) rfl z.2 ht
  rw [hk] at ha
  exact (hm.trans_le (show (m : ℝ) ≤ (k z.1 : ℝ) by exact_mod_cast hzk)).not_ge
    (ha.le.trans hz.le)

omit [T35Space X] in
private theorem compact_prod {A : Set M.Space} (ha : IsCompact A) (hd : IsBoundedSubset D) :
    IsBoundedSubset (A ×ˢ D) := by
  intro f
  have ht : Continuous fun x ↦ sSup ((fun a ↦ |f (a, x)|) '' A) :=
    ha.continuous_sSup (f := fun x a ↦ |f (a, x)|) (by fun_prop)
  obtain ⟨b, hb⟩ := hd ⟨_, ht⟩
  refine ⟨b, ?_⟩
  rintro ⟨a, x⟩ ⟨ha', hx⟩
  have h := (ha.image (f := fun a ↦ |f (a, x)|) (by fun_prop)).bddAbove
  exact (le_csSup h ⟨a, ha', rfl⟩).trans ((le_abs_self _).trans (hb x hx))

omit [T35Space X] in
private theorem ends_prod (hd : IsBoundedSubset D) :
    IsBoundedSubset (M.ends ×ˢ D) := by
  intro f
  by_contra! hn
  choose z hz hg using fun n : ℕ ↦ hn n
  obtain ⟨K, hk, hsub, -⟩ := M.compact_ends (range_subset_iff.mpr
    fun i ↦ (hz i).1) (countable_range fun i ↦ (z i).1)
  obtain ⟨b, hb⟩ := M.compact_prod hk hd f
  obtain ⟨m, hm⟩ := exists_nat_gt b
  exact hm.not_ge ((hg m).le.trans (hb _ ⟨hsub (mem_range_self _), (hz m).2⟩))

omit [T35Space X] in
private theorem merge {A A' E : Set M.Space} (he : E ⊆ A ∪ A')
    (h : IsBoundedSubset (A ×ˢ D)) (h' : IsBoundedSubset (A' ×ˢ D)) :
    IsBoundedSubset (E ×ˢ D) := by
  intro f
  obtain ⟨b, hb⟩ := h f
  obtain ⟨c, hc⟩ := h' f
  refine ⟨max b c, fun z hz ↦ ?_⟩
  rcases he hz.1 with a | a
  · exact (hb z ⟨a, hz.2⟩).trans (le_max_left _ _)
  · exact (hc z ⟨a, hz.2⟩).trans (le_max_right _ _)

/-- Under the richness hypothesis the row limits and ordinary endpoints
form a strongly bounded set. -/
public theorem strong (hr : M.Rich) : IsStronglyBoundedSubset M.B := by
  refine ⟨fun g ↦ ?_, fun Y _ _ _ hd ↦ M.merge subset_rfl (M.rows hr hd) (M.ends_prod hd)⟩
  obtain ⟨b, hb⟩ := (M.ccompact g).isBounded.exists_norm_le
  exact ⟨b, fun x hx ↦ hb _ (mem_image_of_mem _ hx)⟩

private theorem bound_avoids (A : Set M.Space) (h : IsBoundedSubset A)
    (s : ℕ → Set (I × ℕ)) {T : Set I} (ht : T.Countable)
    (hs : ∀ k, s k ⊆ Prod.fst ⁻¹' T) (hh : ∀ k, (cl M.filt (s k) ∩ A).Nonempty)
    (hv : ∀ x : M.Space, ∃ n : ℕ, (⋃ k ≥ n, s k)ᶜ ∈ tr x) : False := by
  have := M.adm.t35Space
  obtain ⟨x, hx⟩ := hits h _ (fun k ↦ FilterSpace.isTopologicalBasis.isOpen
    ⟨_, M.good ht (hs k), rfl⟩) hh
  obtain ⟨n, hn⟩ := hv x
  have hq : Good M.filt (⋃ k ≥ n, s k) :=
    M.good ht (iUnion₂_subset fun k _ ↦ hs k)
  obtain ⟨k, ⟨y, hy, hy'⟩, hk⟩ := (hx _ (FilterSpace.isTopologicalBasis.mem_nhds
    ⟨_, hq.compl, rfl⟩ hn)).exists_gt n
  have := M.adm.neBot
  have := tr_neBot y
  exact compl_notMem (mem_of_superset (show s k ∈ tr y from hy)
    (subset_iUnion₂_of_subset k hk.le subset_rfl)) hy'

private theorem sparse (E : Set (I × ℕ)) (he : E.Infinite) :
    ∃ z : ℕ → I × ℕ, Injective z ∧ (∀ k, z k ∈ E) ∧
      ∀ i, {n | (i, n) ∉ range z} ∈ M.p i := by
  by_cases h : ∃ i, {n | (i, n) ∈ E}.Infinite
  · obtain ⟨i, hi⟩ := h
    let a (k : ℕ) := (hi.natEmbedding _ k).val
    have ha : Injective a := Subtype.val_injective.comp (hi.natEmbedding _).injective
    have aux : ∃ r : ℕ, (range (fun k ↦ a (2 * k + r)))ᶜ ∈ M.p i := by
      rcases (M.p i).mem_or_compl_mem (range (fun k ↦ a (2 * k + 0))) with hm | hm
      · refine ⟨1, mem_of_superset hm ?_⟩
        rintro _ ⟨k, rfl⟩ ⟨l, he⟩
        have := ha he
        omega
      · exact ⟨0, hm⟩
    obtain ⟨r, hr⟩ := aux
    refine ⟨fun k ↦ (i, a (2 * k + r)), ?_, fun k ↦ (hi.natEmbedding _ _).property, ?_⟩
    · intro k l h
      have := ha (congrArg Prod.snd h)
      omega
    · intro j
      by_cases h : j = i
      · subst j
        refine mem_of_superset hr ?_
        rintro _ h ⟨k, he⟩
        exact h ⟨k, congrArg Prod.snd he⟩
      · refine univ_mem' ?_
        rintro _ ⟨k, he⟩
        exact h (congrArg Prod.fst he).symm
  push Not at h
  let z (k : ℕ) := (he.natEmbedding _ k).val
  refine ⟨z, Subtype.val_injective.comp (he.natEmbedding _).injective,
    fun k ↦ (he.natEmbedding _ _).property, ?_⟩
  intro i
  refine mem_of_superset (M.free i (h i).compl_mem_cofinite) ?_
  rintro m h ⟨k, he'⟩
  apply h
  change (i, m) ∈ E
  exact he' ▸ (show z k ∈ E from (he.natEmbedding _ k).property)

private theorem finite_pts {A : Set M.Space} (h : IsBoundedSubset A) :
    (pt M.filt ⁻¹' A).Finite := by
  by_contra he
  obtain ⟨z, hi, hz, hp⟩ := M.sparse _ he
  apply M.bound_avoids A h (fun k ↦ {z k}) (countable_range (Prod.fst ∘ z))
    (fun k ↦ singleton_subset_iff.mpr (mem_range_self k))
    (fun k ↦ ⟨_, mem_singleton _, hz k⟩)
  rintro (a | n | u)
  · by_cases h : a ∈ range z
    · obtain ⟨k, rfl⟩ := h
      refine ⟨k + 1, ?_⟩
      change z k ∉ ⋃ j ≥ k + 1, {z j}
      intro hg
      obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp hg
      exact (Nat.ne_of_lt hj) (hi (show z k = z j from he))
    · exact ⟨0, show a ∉ ⋃ j ≥ (0 : ℕ), {z j} by simpa using h⟩
  · refine ⟨0, mem_map.mpr (mem_of_superset (M.avoid n _ (countable_range
      (Prod.fst ∘ z))) ?_)⟩
    intro i hi he
    obtain ⟨k, -, hk⟩ := mem_iUnion₂.mp he
    exact hi ⟨k, congrArg Prod.fst (show (i, n) = z k from hk).symm⟩
  · refine ⟨0, ?_⟩
    change {i | {n | (i, n) ∉ ⋃ j ≥ (0 : ℕ), {z j}} ∈ M.p i} ∈ u.val
    exact univ_mem' fun i ↦ by simpa using hp i


private abbrev col (i : I) : M.Space := M.dest ⟨pure i, .inr ⟨i, rfl⟩⟩

private theorem finite_aux {A : Set M.Space} (h : IsBoundedSubset A) :
    {i | M.col i ∈ A ∧ i ∉ M.ord}.Finite := by
  by_contra he
  let E := {i | M.col i ∈ A ∧ i ∉ M.ord}
  have hin : E.Infinite := he
  let z (k : ℕ) := (hin.natEmbedding _ k).val
  have hi : Injective z := Subtype.val_injective.comp (hin.natEmbedding _).injective
  have hz (k : ℕ) : M.col (z k) ∈ A ∧ z k ∉ M.ord := (hin.natEmbedding _ k).property
  let F (k : ℕ) : Set (I × ℕ) := Prod.fst ⁻¹' ({z k} : Set I)
  have ht (i : I) : ∃ n : ℕ, ∀ k ≥ n, i ≠ z k := by
    by_cases h : i ∈ range z
    · obtain ⟨k, rfl⟩ := h
      exact ⟨k + 1, fun m hm e ↦ (Nat.ne_of_lt hm) (hi e)⟩
    exact ⟨0, fun k _ e ↦ h ⟨k, e.symm⟩⟩
  apply M.bound_avoids A h F (countable_range z)
    (fun k ↦ preimage_mono (singleton_subset_iff.mpr (mem_range_self k)))
    (fun k ↦ ⟨M.col (z k), (M.fst_mem (pure (z k)) _).mpr (by simp), (hz k).1⟩)
  have tail (i n) (h : ∀ k ≥ n, i ≠ z k) (m : ℕ) : (i, m) ∉ ⋃ k ≥ n, F k := by
    intro hm
    obtain ⟨k, hk, he⟩ := mem_iUnion₂.mp hm
    exact h k hk he
  rintro (⟨i, m⟩ | m | u)
  · obtain ⟨n, hn⟩ := ht i
    exact ⟨n, tail i n hn m⟩
  · refine ⟨0, mem_map.mpr (mem_of_superset (M.avoid m _ (countable_range z)) ?_)⟩
    exact fun i hi ↦ tail i 0 (fun k _ e ↦ hi ⟨k, e.symm⟩) m
  · rcases u.property with ⟨T, hT, -, hto⟩ | ⟨i, hu⟩
    · refine ⟨0, ?_⟩
      change {i | {m | (i, m) ∉ ⋃ k ≥ 0, F k} ∈ M.p i} ∈ u.val
      exact mem_of_superset hT fun i ht ↦
        univ_mem' (tail i 0 fun k _ e ↦ (hz k).2 (e ▸ hto ht))
    · obtain ⟨n, hn⟩ := ht i
      refine ⟨n, ?_⟩
      change {j | {m | (j, m) ∉ ⋃ k ≥ n, F k} ∈ M.p j} ∈ u.val
      rw [hu]
      change {m | (i, m) ∉ ⋃ k ≥ n, F k} ∈ M.p i
      exact univ_mem' (tail i n hn)

/-- All bounded sets are strongly bounded for these systems. -/
public theorem property_b (hr : M.Rich) : HasPropertyB M.Space := by
  refine ⟨M.adm.t35Space, fun A ha ↦ ⟨ha, fun Y _ _ D hd ↦ ?_⟩⟩
  have hf := ((M.finite_pts ha).image (pt M.filt)).union ((M.finite_aux ha).image M.col)
  apply M.merge _ ((M.strong hr).2 Y inferInstance _ hd) (M.compact_prod hf.isCompact hd)
  rintro (z | n | u) hx
  · exact Or.inr (Or.inl ⟨z, hx, rfl⟩)
  · exact Or.inl (Or.inl ⟨n, rfl⟩)
  by_cases h : M.Ordinary u.val
  · exact Or.inl (Or.inr ⟨u, h, rfl⟩)
  obtain ⟨i, hi⟩ := u.property.resolve_left h
  have he : u = ⟨pure i, .inr ⟨i, rfl⟩⟩ := Subtype.ext hi
  subst u
  exact Or.inr (Or.inr ⟨i, ⟨hx, fun h' ↦ h ⟨{i}, by simp, countable_singleton _,
    singleton_subset_iff.mpr h'⟩⟩, rfl⟩)

end System

end TopologyByExample.OpenProblems.Resolved.MarkerRows
