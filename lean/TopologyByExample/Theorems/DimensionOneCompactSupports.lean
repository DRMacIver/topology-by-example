/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenExpansions
import Mathlib.Topology.Ultrafilter
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation

/-!
# Compact tests in dimension one

Consider a downward directed family of closed sets with empty intersection.
On the core where every open expansion is adherent, the closure of a compact
set must miss some term. The order bound on finite covers is used twice,
first to choose small open expansions of a subsequence of closed sets
and then to exclude accumulation of that subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter
open scoped Function

namespace TopologyByExample.TailDimension

variable {X ι : Type*} [TopologicalSpace X] {D : ι → Set X}

private theorem expand_three [DimAtMostOneSpace X] {A B C : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hc : IsClosed C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C) :
    ∃ U V W : Set X, IsOpen U ∧ IsOpen V ∧ IsOpen W ∧ A ⊆ U ∧ B ⊆ V ∧ C ⊆ W ∧
      (∀ x ∈ U, x ∈ V → x ∉ W) := by
  let O : Fin 3 → Set X := ![(B ∪ C)ᶜ, (A ∪ C)ᶜ, (A ∪ B)ᶜ]
  have ho (i : Fin 3) : IsOpen (O i) := by
    fin_cases i
    · exact (hb.union hc).isOpen_compl
    · exact (ha.union hc).isOpen_compl
    · exact (ha.union hb).isOpen_compl
  have he : (⋃ i, O i) = univ := by
    apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases h : x ∈ A
    · exact ⟨0, fun h' ↦ h'.elim (disjoint_left.mp hab h) (disjoint_left.mp hac h)⟩
    by_cases h' : x ∈ B
    · exact ⟨1, fun h'' ↦ h''.elim h (disjoint_left.mp hbc h')⟩
    exact ⟨2, fun h'' ↦ h''.elim h h'⟩
  obtain ⟨V, hv, hs, hcov, hord⟩ := DimAtMostOneSpace.out 3 O ho he
  refine ⟨V 0, V 1, V 2, hv 0, hv 1, hv 2, ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    fin_cases i
    · exact hi
    · exact (hs 1 hi (Or.inl hx)).elim
    · exact (hs 2 hi (Or.inl hx)).elim
  · intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    fin_cases i
    · exact (hs 0 hi (Or.inl hx)).elim
    · exact hi
    · exact (hs 2 hi (Or.inr hx)).elim
  · intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    fin_cases i
    · exact (hs 0 hi (Or.inr hx)).elim
    · exact (hs 1 hi (Or.inr hx)).elim
    · exact hi
  · intro x h0 h1 h2
    have hall : {i : Fin 3 | x ∈ V i} = univ := by
      apply eq_univ_of_forall
      intro i
      fin_cases i
      · exact h0
      · exact h1
      · exact h2
    have h := hord x
    rw [hall, ncard_univ, Nat.card_fin] at h
    omega

variable [SemilatticeSup ι]

private theorem compact_bound [OrderBot ι] (hd : Antitone D)
    (hc : ∀ n, IsClosed (D n)) (he : ∀ x, ∃ n, x ∉ D n) {H : Set X} (hk : IsCompact H) :
    ∃ n, Disjoint H (D n) := by
  have hcov : H ⊆ ⋃ n, (D n)ᶜ :=
    fun y _ ↦ mem_iUnion.mpr (he y)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun n ↦ (D n)ᶜ) (fun n ↦ (hc n).isOpen_compl) hcov
  refine ⟨s.sup id, disjoint_left.mpr fun y hy hz ↦ ?_⟩
  obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (hs hy)
  exact hiy (hd (Finset.le_sup (f := id) hi) hz)

private theorem contact [DimAtMostOneSpace X] (hd : Antitone D) (hc : ∀ n, IsClosed (D n))
    (hpt : ∀ x : X, ∃ i, Disjoint (closure ({x} : Set X)) (D i))
    {H : Set X} (hk : IsCompact H) (hH : H ⊆ Core D) {z : X} (hz : z ∈ closure H) :
    ∃ x ∈ H, (closure ({x} : Set X) ∩ closure ({z} : Set X)).Nonempty := by
  obtain ⟨f, hf, hzf⟩ := mem_closure_iff_ultrafilter.mp hz
  obtain ⟨x, hx, hxf⟩ := isCompact_iff_ultrafilter_le_nhds.mp hk f (le_principal_iff.mpr hf)
  refine ⟨x, hx, ?_⟩
  by_contra h
  obtain ⟨i, hi⟩ := hpt x
  obtain ⟨j, hj⟩ := hpt z
  obtain ⟨U, V, W, hu, hv, hw, hxu, hzv, hsw, hd'⟩ :=
    expand_three isClosed_closure isClosed_closure (hc (i ⊔ j))
      (disjoint_left.mpr fun y hy hz' ↦ h ⟨y, hy, hz'⟩)
      (hi.mono_right (hd le_sup_left)) (hj.mono_right (hd le_sup_right))
  have hf' : H ∩ (U ∩ V) ∈ (f : Filter X) :=
    inter_mem hf (inter_mem (hxf (hu.mem_nhds (hxu (subset_closure rfl))))
      (hzf (hv.mem_nhds (hzv (subset_closure rfl)))))
  obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem hf'
  obtain ⟨v, hv', hvt⟩ :=
    (mem_closure_iff.mp (hH hy _ W hw hsw)) (U ∩ V) (hu.inter hv) hy'
  exact hd' v hv'.1 hv'.2 hvt

private def Small (D : ι → Set X) (x : X) (V : Set X) : Prop :=
  ∀ (n : ι) (U W : Set X), IsOpen U → x ∈ U → IsOpen W → D n ⊆ W → ¬ (U ∩ W ⊆ V)

private theorem small_one (hd : Antitone D) {x : X} (hx : x ∈ Core D)
    {A B C : Set X} (h : ∀ y ∈ A, y ∈ B → y ∉ C) :
    Small D x A ∨ Small D x B ∨ Small D x C := by
  by_contra! hn
  unfold Small at hn
  push Not at hn
  obtain ⟨⟨i, U, W, hu, hxu, hw, hwi, ha⟩,
    ⟨j, V, Y, hv, hxv, hy, hyj, hb⟩,
    ⟨k, T, Z, ht, hxt, hz, hzk, hc⟩⟩ := hn
  let m := i ⊔ (j ⊔ k)
  have hs : D m ⊆ W ∩ (Y ∩ Z) :=
    subset_inter ((hd le_sup_left).trans hwi)
      (subset_inter ((hd (le_sup_left.trans le_sup_right)).trans hyj)
        ((hd (le_sup_right.trans le_sup_right)).trans hzk))
  obtain ⟨y, ⟨h1, h2, h3⟩, h4, h5, h6⟩ :=
    mem_closure_iff.mp (hx m _ (hw.inter (hy.inter hz)) hs)
      _ (hu.inter (hv.inter ht)) ⟨hxu, hxv, hxt⟩
  exact h y (ha ⟨h1, h4⟩) (hb ⟨h2, h5⟩) (hc ⟨h3, h6⟩)

private theorem subunion_closed {D : ℕ → Set X} (hd : Antitone D) (hc : ∀ n, IsClosed (D n))
    (he : ∀ x, ∃ n, x ∉ D n) {A : ℕ → Set X} (ha : ∀ n, IsClosed (A n))
    (hs : ∀ n, A n ⊆ D n) (s : Set ℕ) :
    IsClosed (⋃ n ∈ s, A n) := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨m, hm⟩ := he x
  let F := (Iio m) ∩ s
  have hf : F.Finite := (finite_Iio m).subset inter_subset_left
  have hb : (⋃ n ∈ s, A n) ⊆ (⋃ n ∈ F, A n) ∪ D m := by
    intro y hy
    obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp hy
    rcases lt_or_ge n m with h | h
    · exact Or.inl (mem_iUnion₂.mpr ⟨n, ⟨h, hn⟩, hny⟩)
    · exact Or.inr (hd h (hs n hny))
  have h := closure_minimal hb ((hf.isClosed_biUnion fun n _ ↦ ha n).union (hc m)) hx
  obtain ⟨n, hn, hx'⟩ := mem_iUnion₂.mp (h.resolve_right hm)
  exact mem_iUnion₂.mpr ⟨n, hn.2, hx'⟩

private theorem split_three {s : Set ℕ} (hs : s.Infinite) (i : ℕ) :
    ∃ a b c : Set ℕ, (a.Infinite ∧ a ⊆ s ∩ Ioi i) ∧ (b.Infinite ∧ b ⊆ s ∩ Ioi i) ∧
      (c.Infinite ∧ c ⊆ s ∩ Ioi i) ∧ Disjoint a b ∧ Disjoint a c ∧ Disjoint b c := by
  have h : (s ∩ Ioi i).Infinite := by
    simpa only [sdiff_eq, compl_Iic] using hs.sdiff (finite_Iic i)
  let e := Set.Infinite.natEmbedding (s ∩ Ioi i) h
  have hinj {j k : ℕ} (hjk : (e j).val = (e k).val) : j = k := e.injective (Subtype.ext hjk)
  let part (k : ℕ) := range fun j : ℕ ↦ (e (3 * j + k)).val
  have hpart (k : ℕ) : (part k).Infinite ∧ part k ⊆ s ∩ Ioi i := by
    refine ⟨infinite_range_of_injective ?_, range_subset_iff.mpr fun j ↦ (e _).property⟩
    intro x y hxy
    have := hinj hxy
    omega
  have hd (k l : ℕ) (hkl : k < l) (hl : l < 3) : Disjoint (part k) (part l) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, hxy⟩
    have := hinj hxy
    omega
  exact ⟨_, _, _, hpart 0, hpart 1, hpart 2, hd 0 1 (by decide) (by decide),
    hd 0 2 (by decide) (by decide), hd 1 2 (by decide) (by decide)⟩

private theorem thin [DimAtMostOneSpace X] (hd : Antitone D)
    {A : ℕ → Set X} (closed : ∀ s : Set ℕ, IsClosed (⋃ n ∈ s, A n))
    (hp : Pairwise (Disjoint on A)) {d : ℕ → X}
    (hdc : ∀ n, d n ∈ Core D) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ ∃ V : ℕ → Set X,
      (∀ j, IsOpen (V j)) ∧ (∀ j, Small D (d (g j)) (V j)) ∧
      ∀ j k, j < k → A (g k) ⊆ V j := by
  let S := {s : Set ℕ // s.Infinite}
  let i (s : S) := s.property.nonempty.choose
  have hi (s : S) : i s ∈ s.val := s.property.nonempty.choose_spec
  have step (s : S) : ∃ (t : S) (V : Set X), t.val ⊆ s.val ∩ Ioi (i s) ∧
      IsOpen V ∧ Small D (d (i s)) V ∧ ∀ j ∈ t.val, A j ⊆ V := by
    obtain ⟨a, b, c, ha', hb', hc', hab, hac, hbc⟩ := split_three s.property (i s)
    have hdis {a b : Set ℕ} (h : Disjoint a b) :
        Disjoint (⋃ n ∈ a, A n) (⋃ n ∈ b, A n) := by
      apply disjoint_left.mpr
      intro x hx hy
      obtain ⟨j, hj, hx'⟩ := mem_iUnion₂.mp hx
      obtain ⟨k, hk, hy'⟩ := mem_iUnion₂.mp hy
      exact disjoint_left.mp (hp (show j ≠ k from
        fun heq ↦ disjoint_left.mp h (heq ▸ hj) hk)) hx' hy'
    obtain ⟨U, V, W, hu, hv, hw, hua, hvb, hwc, ht⟩ :=
      expand_three (closed a) (closed b) (closed c) (hdis hab) (hdis hac) (hdis hbc)
    rcases small_one hd (hdc (i s)) ht with h | h | h
    · exact ⟨⟨a, ha'.1⟩, U, ha'.2, hu, h, iUnion₂_subset_iff.mp hua⟩
    · exact ⟨⟨b, hb'.1⟩, V, hb'.2, hv, h, iUnion₂_subset_iff.mp hvb⟩
    · exact ⟨⟨c, hc'.1⟩, W, hc'.2, hw, h, iUnion₂_subset_iff.mp hwc⟩
  choose next V hsub hopen hsmall hinc using step
  let f : ℕ → S := Nat.rec ⟨univ, infinite_univ⟩ fun _ t ↦ next t
  have hmono : Antitone fun n ↦ (f n).val :=
    antitone_nat_of_succ_le fun n ↦ (hsub (f n)).trans inter_subset_left
  refine ⟨fun n ↦ i (f n), strictMono_nat_of_lt_succ fun n ↦
    (hsub (f n) (hi (f (n + 1)))).2, fun n ↦ V (f n), fun n ↦ hopen (f n),
    fun n ↦ hsmall (f n), ?_⟩
  intro j k hjk
  exact hinc (f j) _ (hmono (show j + 1 ≤ k from hjk) (hi (f k)))

private theorem no_cluster [DimAtMostOneSpace X] [OrderBot ι] (hd : Antitone D)
    (hc : ∀ n, IsClosed (D n)) (hpt : ∀ x : X, ∃ i, Disjoint (closure ({x} : Set X)) (D i))
    {F : ℕ → Set X} (hf : Antitone F) (hcF : ∀ n, IsClosed (F n)) (he : ∀ x, ∃ n, x ∉ F n)
    {d : ℕ → X} {x : X} (hx : MapClusterPt x atTop d) (hk : IsCompact (closure ({x} : Set X)))
    {A V : ℕ → Set X} (ha : ∀ n, IsClosed (A n)) (hs : ∀ n, A n ⊆ F n)
    (hn : ∀ n, (A n).Nonempty) (had : ∀ n, A n ⊆ closure ({d n} : Set X))
    (hv : ∀ n, IsOpen (V n)) (hsmall : ∀ n, Small D (d n) (V n))
    (hinc : ∀ j k, j < k → A k ⊆ V j) : False := by
  choose b hb using fun k ↦ hpt (d k)
  let W (k : ℕ) := (D (b k))ᶜ ∩ ⋂ j ∈ Finset.range k, V j
  have hw (k : ℕ) : IsOpen (W k) :=
    (hc _).isOpen_compl.inter (isOpen_biInter_finset fun j _ ↦ hv j)
  have haw (k : ℕ) : A k ⊆ W k := by
    intro y hy
    exact ⟨disjoint_left.mp (hb k) (had k hy),
      mem_iInter₂.mpr fun j hj ↦ hinc j k (Finset.mem_range.mp hj) hy⟩
  obtain ⟨l, hl⟩ := compact_bound hf hcF he hk
  obtain ⟨i, hi⟩ := hpt x
  let B := ⋃ j ∈ Ici l, A j
  let C := D i \ ⋃ k, W k
  have hb' : IsClosed B := subunion_closed hf hcF he ha hs (Ici l)
  have hc' : IsClosed C := (hc i).sdiff (isOpen_iUnion hw)
  have hbl : B ⊆ F l := iUnion₂_subset fun j hj ↦ (hs j).trans (hf hj)
  have hbc : Disjoint B C := by
    apply disjoint_left.mpr
    intro y hy hy'
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp hy
    exact hy'.2 (mem_iUnion.mpr ⟨j, haw j hj⟩)
  obtain ⟨U, O, P, hu, ho, hp, hxu, hbo, hcp, ht⟩ :=
    expand_three isClosed_closure hb' hc' (hl.mono_right hbl) (hi.mono_right sdiff_subset) hbc
  have hfreq : ∃ᶠ j in atTop, d j ∈ U :=
    hx.frequently (p := fun y ↦ y ∈ U) (hu.mem_nhds (hxu (subset_closure rfl)))
  obtain ⟨j, hj, hjl⟩ := (hfreq.and_eventually (eventually_ge_atTop l)).exists
  obtain ⟨y, hy⟩ := hn j
  have hjo : d j ∈ O :=
    (specializes_iff_mem_closure.mpr (had j hy)).mem_open ho
      (hbo (mem_iUnion₂.mpr ⟨j, hjl, hy⟩))
  let N := i ⊔ (Finset.range (j + 1)).sup b
  have hN : D N ⊆ P ∪ V j := by
    intro z hz
    by_cases h : z ∈ ⋃ k, W k
    · obtain ⟨k, hk'⟩ := mem_iUnion.mp h
      have hjk : j < k := by
        by_contra! hle
        have hkb : b k ≤ N := le_trans
          (Finset.le_sup (f := b) (Finset.mem_range.mpr (Nat.lt_succ_of_le hle))) le_sup_right
        exact hk'.1 (hd hkb hz)
      exact Or.inr (mem_iInter₂.mp hk'.2 j (Finset.mem_range.mpr hjk))
    · exact Or.inl (hcp ⟨hd le_sup_left hz, h⟩)
  exact hsmall j N (U ∩ O) (P ∪ V j) (hu.inter ho) ⟨hj, hjo⟩ (hp.union (hv j)) hN
    fun z hz ↦ hz.2.resolve_left (ht z hz.1.1 hz.1.2)

/-- In dimension at most one with compact point closures, a compact subset of the
core of a downward directed closed family with empty intersection has countably
compact closure. -/
theorem countablyCompact_closure_of_subset_core [DimAtMostOneSpace X] [OrderBot ι]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hd : Antitone D)
    (hc : ∀ i, IsClosed (D i)) (he : ∀ x, ∃ i, x ∉ D i)
    {H : Set X} (hh : IsCompact H) (hH : H ⊆ Core D) : IsCountablyCompact (closure H) := by
  have hpt := fun x ↦ compact_bound hd hc he (hp x)
  apply IsCountablyCompact.of_seq_clusterPt
  intro z hz
  obtain ⟨m, hm⟩ := eventually_atTop.mp hz
  let F (n : ℕ) := closure (z '' Ici n)
  have hF : Antitone F := fun _ _ h ↦ closure_mono (image_mono (Ici_subset_Ici.mpr h))
  have hcF : ∀ n, IsClosed (F n) := fun _ ↦ isClosed_closure
  by_contra h
  have heF (x : X) : ∃ n, x ∉ F n := by
    by_contra! hx
    have hsub : z '' Ici m ⊆ closure H := image_subset_iff.mpr fun n hn ↦ hm n hn
    have hxm : x ∈ closure H := closure_minimal hsub isClosed_closure (hx m)
    refine h ⟨x, hxm, mapClusterPt_iff_frequently.mpr fun s hs ↦
      frequently_atTop.mpr fun n ↦ ?_⟩
    obtain ⟨_, hy, i, hi, rfl⟩ := mem_closure_iff_nhds.mp (hx n) s hs
    exact ⟨i, hi, hy⟩
  choose b hb using fun n ↦ compact_bound hF hcF heF (hp (z n))
  let f : ℕ → ℕ := Nat.rec m fun _ i ↦ max (i + 1) (b i)
  have hf : StrictMono f :=
    strictMono_nat_of_lt_succ fun n ↦ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  choose c hh' hit using fun n ↦ contact hd hc hpt hh hH
    (hm (f n) (hf.monotone (Nat.zero_le n)))
  let A (n : ℕ) := closure ({c n} : Set X) ∩ closure ({z (f n)} : Set X)
  have ha (n : ℕ) : IsClosed (A n) := isClosed_closure.inter isClosed_closure
  have hs' (n : ℕ) : A n ⊆ F (f n) := inter_subset_right.trans
    (closure_mono (singleton_subset_iff.mpr (mem_image_of_mem z self_mem_Ici)))
  have hs (n : ℕ) : A n ⊆ F n := (hs' n).trans (hF (hf.id_le n))
  have hdis {i j : ℕ} (hij : i < j) : Disjoint (A i) (A j) := by
    have hbj : b (f i) ≤ f j := le_trans (le_max_right _ _) (hf.monotone (Nat.succ_le_of_lt hij))
    exact (hb (f i)).mono inter_subset_right ((hs' j).trans (hF hbj))
  have hpair : Pairwise (Disjoint on A) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact hdis h'
    · exact (hdis h').symm
  obtain ⟨g, hg, V, hv, hsmall, hinc⟩ :=
    thin hd (subunion_closed hF hcF heF ha hs) hpair (d := c) fun i ↦ hH (hh' i)
  obtain ⟨x, _, hx⟩ := hh.isCountablyCompact.seq_clusterPt
    (fun n ↦ c (g n)) (Eventually.of_forall fun n ↦ hh' _)
  exact no_cluster hd hc hpt hF hcF heF hx (hp x) (A := fun n ↦ A (g n)) (fun n ↦ ha _)
    (fun n ↦ (hs _).trans (hF (hg.id_le n))) (fun _ ↦ hit _) (fun _ ↦ inter_subset_left)
    hv hsmall hinc

/-- If closed countably compact sets are compact, the core of a downward directed
closed family cuts out a part of each compact set whose closure misses some term. -/
theorem bounded_core_of_compact_points [DimAtMostOneSpace X] [OrderBot ι]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hcc : ∀ H : Set X, IsClosed H → IsCountablyCompact H → IsCompact H)
    (hd : Antitone D) (hc : ∀ i, IsClosed (D i)) (he : ∀ x, ∃ i, x ∉ D i)
    {K : Set X} (hk : IsCompact K) :
    ∃ i, Disjoint (closure (K ∩ Core D)) (D i) :=
  compact_bound hd hc he (hcc _ isClosed_closure
    (countablyCompact_closure_of_subset_core hp hd hc he
      (hk.inter_right (isClosed_core D)) inter_subset_right))

end TopologyByExample.TailDimension
