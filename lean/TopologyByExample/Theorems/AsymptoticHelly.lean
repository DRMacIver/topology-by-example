/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
public import Mathlib.Topology.Order.LiminfLimsup
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A selection theorem for asymptotically increasing functions on a well-order

Helly's selection theorem says that a bounded sequence of increasing functions on a linear order has
a pointwise convergent subsequence. On a well-ordered set it is enough that the functions are
increasing in the limit: for `i ≤ j` and `ε > 0`, all but finitely many functions `h k` of the
sequence satisfy `h k i - ε ≤ h k j`. The index set may have any cardinality.

## Main statements

* `TopologyByExample.exists_strictMono_forall_exists_tendsto`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The step of the selection theorem: if the values at the indices in each initial segment given
by an element of `T` can be made to converge along a finer filter, so can those at the indices in
`T`. -/
theorem exists_le_forall_exists_tendsto_step {κ I : Type*} [LinearOrder I]
    {h : κ → I → ℝ} {C : ℝ} (hC : ∀ k i, |h k i| ≤ C) {F₀ : Filter κ}
    (hm : ∀ i j, i ≤ j → ∀ ε > 0, ∀ᶠ k in F₀, h k i - ε ≤ h k j) {T : Set I}
    (hT : ∀ i ∈ T, ∀ F ≤ F₀, F.NeBot → F.IsCountablyGenerated →
      ∃ G ≤ F, G.NeBot ∧ G.IsCountablyGenerated ∧ ∀ j < i, ∃ l, Tendsto (h · j) G (𝓝 l))
    (F : Filter κ) (hF : F ≤ F₀) [F.NeBot] [F.IsCountablyGenerated] :
    ∃ G ≤ F, G.NeBot ∧ G.IsCountablyGenerated ∧ ∀ j ∈ T, ∃ l, Tendsto (h · j) G (𝓝 l) := by
  rcases T.eq_empty_or_nonempty with rfl | ⟨i₁, hi₁⟩
  · exact ⟨F, le_rfl, ‹_›, ‹_›, fun j hj ↦ hj.elim⟩
  -- The supremum of the upper limits of the values at the indices in `T`.
  let V : Set ℝ := {c | ∃ j ∈ T, ∃ᶠ k in F, c ≤ h k j}
  have hVb : BddAbove V := by
    refine ⟨C, ?_⟩
    rintro c ⟨j, -, hj⟩
    obtain ⟨k, hk⟩ := hj.exists
    exact hk.trans (le_of_abs_le (hC k j))
  have hVn : V.Nonempty :=
    ⟨-C, i₁, hi₁, (Eventually.of_forall fun k ↦ neg_le_of_abs_le (hC k i₁)).frequently⟩
  set c := sSup V
  have hlt : ∀ j ∈ T, ∀ d, c < d → ∀ᶠ k in F, h k j < d := by
    intro j hj d hd
    have hn : ¬ ∃ᶠ k in F, d ≤ h k j := fun hf ↦ not_le.2 hd (le_csSup hVb ⟨j, hj, hf⟩)
    simpa only [not_frequently, not_le] using hn
  by_cases hatt : ∃ i ∈ T, ∀ d < c, ∃ᶠ k in F, d ≤ h k i
  · -- The supremum is attained at `i`: make the values at `i` converge to it.
    obtain ⟨i, hi, hfreq⟩ := hatt
    let F' := F ⊓ comap (h · i) (𝓝 c)
    have hF'n : F'.NeBot := by
      refine inf_neBot_iff_frequently_right.2 fun {p} hp ↦ ?_
      obtain ⟨s, hs, hsp⟩ := mem_comap.1 hp
      obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.1 hs
      obtain ⟨d, had, hdc⟩ := exists_between hab.1
      exact ((hfreq d hdc).and_eventually (hlt i hi b hab.2)).mono fun k hk ↦
        hsp (hsub ⟨had.trans_le hk.1, hk.2⟩)
    obtain ⟨G, hG, hGn, hGc, hconv⟩ := hT i hi F' (inf_le_left.trans hF) hF'n inferInstance
    refine ⟨G, hG.trans inf_le_left, hGn, hGc, fun j hj ↦ ?_⟩
    rcases lt_or_ge j i with hji | hij
    · exact hconv j hji
    refine ⟨c, tendsto_order.2 ⟨fun d hd ↦ ?_, fun d hd ↦
      (hlt j hj d hd).filter_mono (hG.trans inf_le_left)⟩⟩
    have hti : Tendsto (h · i) G (𝓝 c) := tendsto_comap.mono_left (hG.trans inf_le_right)
    filter_upwards [hti.eventually (lt_mem_nhds (show (c + d) / 2 < c by linarith)),
      (hm i j hij ((c - d) / 2) (by linarith)).filter_mono
        (hG.trans (inf_le_left.trans hF))] with k h1 h2
    linarith
  · -- Otherwise `T` has a cofinal sequence, and we diagonalise.
    push Not at hatt
    choose! d hd hdf using hatt
    have hseq : ∀ n : ℕ, ∃ i ∈ T, ∃ᶠ k in F, c - 1 / ((n : ℝ) + 1) ≤ h k i := by
      intro n
      obtain ⟨b, ⟨i, hi, hb⟩, hcb⟩ := exists_lt_of_lt_csSup hVn
        (show c - 1 / ((n : ℝ) + 1) < sSup V from sub_lt_self _ (by positivity))
      exact ⟨i, hi, hb.mono fun k hk ↦ hcb.le.trans hk⟩
    choose i hi hif using hseq
    have hcof : ∀ j ∈ T, ∃ n, j < i n := by
      intro j hj
      by_contra! hle
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < (c - d j) / 2 by linarith [hd j hj])
      obtain ⟨k, hk1, hk2, hk3⟩ := ((hif n).and_eventually
        (((hm (i n) j (hle n) ((c - d j) / 2) (by linarith [hd j hj])).filter_mono hF).and
          (hdf j hj))).exists
      linarith
    let P := {G : Filter κ // G ≤ F₀ ∧ G.NeBot ∧ G.IsCountablyGenerated}
    have hstep : ∀ (n : ℕ) (G : P), ∃ G' : P, G'.val ≤ G.val ∧
        ∀ j < i n, ∃ l, Tendsto (h · j) G'.val (𝓝 l) := fun n G ↦ by
      obtain ⟨G', h1, h2, h3, h4⟩ := hT (i n) (hi n) G.val G.property.1 G.property.2.1
        G.property.2.2
      exact ⟨⟨G', h1.trans G.property.1, h2, h3⟩, h1, h4⟩
    choose next hnext hconv using hstep
    let g : ℕ → P := fun n ↦ Nat.rec ⟨F, hF, ‹_›, ‹_›⟩ (fun n G ↦ next n G) n
    have hanti : Antitone fun n ↦ (g n).val := antitone_nat_of_succ_le fun n ↦ hnext n (g n)
    have : Nonempty κ := (‹F.NeBot›.nonempty)
    have : ∀ n, (g n).val.IsCountablyGenerated := fun n ↦ (g n).property.2.2
    refine ⟨⨅ n, (g n).val, iInf_le _ 0, iInf_neBot_of_directed hanti.directed_ge
      fun n ↦ (g n).property.2.1, inferInstance, fun j hj ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcof j hj
    obtain ⟨l, hl⟩ := hconv n (g n) j hn
    exact ⟨l, hl.mono_left (iInf_le _ (n + 1))⟩

/-- A bounded sequence of real functions on a well-ordered set that are increasing in the limit has
a pointwise convergent subsequence. -/
theorem exists_strictMono_forall_exists_tendsto {I : Type*} [LinearOrder I] [WellFoundedLT I]
    {h : ℕ → I → ℝ} {C : ℝ} (hC : ∀ k i, |h k i| ≤ C)
    (hm : ∀ i j, i ≤ j → ∀ ε > 0, ∀ᶠ k in atTop, h k i - ε ≤ h k j) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i, ∃ l, Tendsto (fun k ↦ h (φ k) i) atTop (𝓝 l) := by
  have key : ∀ i : I, ∀ F ≤ atTop, F.NeBot → F.IsCountablyGenerated →
      ∃ G ≤ F, G.NeBot ∧ G.IsCountablyGenerated ∧ ∀ j < i, ∃ l, Tendsto (h · j) G (𝓝 l) := by
    intro i
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro F hF _ _
      exact exists_le_forall_exists_tendsto_step hC hm (T := Iio i) (fun j hj ↦ ih j hj) F hF
  obtain ⟨G, hG, _, _, hconv⟩ :=
    exists_le_forall_exists_tendsto_step hC hm (T := univ) (fun i _ ↦ key i) atTop le_rfl
  obtain ⟨u, hu⟩ := exists_seq_tendsto G
  obtain ⟨ψ, hψ, huψ⟩ := strictMono_subseq_of_tendsto_atTop (hu.mono_right hG)
  refine ⟨u ∘ ψ, huψ, fun i ↦ ?_⟩
  obtain ⟨l, hl⟩ := hconv i (mem_univ i)
  exact ⟨l, hl.comp (hu.comp hψ.tendsto_atTop)⟩

end TopologyByExample
