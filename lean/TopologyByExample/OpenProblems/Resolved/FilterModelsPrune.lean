/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsReady
public import TopologyByExample.Forcing.FilterMiller.Prune

/-!
# Decisions on a member of a P-point

If a property is settled far from each node for all numbers in a member of a P-point, then we
divide `ω` into intervals and keep only the steps inside every fourth of them. The pruned condition
is wide for the same promise when the intervals contain windows for the first sets of a test
sequence. It has the property for all numbers in a member of the P-point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.PPointLimit Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → ZFSet.{u} → Prop} {p q r : Pre}
  {𝒜 ℬ U : ZFSet.{u}} {o s t : Finset ℕ} {i : ℕ}

/-- An interval of the partition deals with the nodes and numbers below it, and with the first sets
of a test sequence. -/
structure Deals (A : ℕ → Pre → ZFSet.{u} → Prop) (𝒜 : ZFSet.{u}) (q : Pre) (T : ℕ → Set ℕ)
    (X : Set ℕ) (j u v : ℕ) : Prop where
  lt : u < v
  window : ∀ l, l ≤ j → Window (inside q.Z (T l)) j u v
  late : ∀ s ∈ q.S, (∀ a ∈ s, a < u) → ∀ i ∈ X, v ≤ i → i ∈ Far A 𝒜 q s
  holds : ∀ s ∈ q.S, (∀ a ∈ s, a < u) → ∀ i < u, i ∈ Far A 𝒜 q s → ∀ t ∈ q.S, Ext s t → t ≠ s →
    (∀ a ∈ t, a ∉ s → v ≤ a) → A i (above t q) 𝒜

private theorem deals_def {L H : ℕ → Finset ℕ → Prop} {S : Set (Finset ℕ)} {X : Set ℕ}
    (hS : Real V S) (hX : Real V X)
    (hL : DefinablePred V (fun ρ ↦ L (de ℕ (ρ 0)) (de (Finset ℕ) (ρ 1))))
    (hH : DefinablePred V (fun ρ ↦ H (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0)))) :
    DefinablePred V (fun ρ ↦
      (∀ s ∈ S, (∀ a ∈ s, a < de ℕ (ρ 1)) → ∀ i ∈ X, de ℕ (ρ 2) ≤ i → L i s) ∧
      ∀ s ∈ S, (∀ a ∈ s, a < de ℕ (ρ 1)) → ∀ i < de ℕ (ρ 1), L i s → ∀ t ∈ S, Ext s t → t ≠ s →
        (∀ a ∈ t, a ∉ s → de ℕ (ρ 2) ≤ a) → H i t) := by
  rdef [hL, hH]

/-- A partition of `ω` into intervals which deal with the nodes and numbers below them. -/
theorem exists_partition (hA : Forced V A) (hq : Good V q 𝒜) {T : ℕ → Set ℕ}
    (hT : STerm V fun ρ ↦ T (de ℕ (ρ 0))) (hTP : ∀ l, Pos q.Z (T l)) {X : Set ℕ}
    (hX : Real V X) (hXq : ∀ s ∈ q.S, ∃ k, ∀ i ∈ X, k ≤ i → i ∈ Far A 𝒜 q s) :
    ∃ n : ℕ → ℕ, (∀ j, Deals A 𝒜 q T X j (n j) (n (j + 1))) ∧ Term V (fun ρ ↦ n (de ℕ (ρ 0))) := by
  have hA𝒜 : DefTerm V fun _ ↦ 𝒜 := .const hq.rows.mem
  have h1 : STerm V (fun ρ ↦ Far A 𝒜 q (de (Finset ℕ) (ρ 0))) :=
    hA.far hA𝒜 (.const hq.real) (.ofDef (.var 0))
  have hS := hq.real.S
  have hZ := hq.real.Z
  have hR : DefinablePred V fun ρ ↦ Deals A 𝒜 q T X (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2)) := by
    have h3 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 1)) (above (de (Finset ℕ) (ρ 0)) q) 𝒜) :=
      app_nat_pre hA.defn (.ofDef (.var 1)) (.above (.ofDef (.var 0)) (.const hq.real)) hA𝒜
    have h4 : DefinablePred V fun ρ ↦ ∀ l, l ≤ de ℕ (ρ 0) →
        Window (inside q.Z (T l)) (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2)) := by
      have h2 : STerm V fun ρ ↦ inside q.Z (T (de ℕ (ρ 0))) := by
        unfold inside
        rdef [hT]
      pdef [STerm.window, h2]
    exact ((Term.lt (.ofDef (.var 1)) (.ofDef (.var 2))).and (h4.and
      (deals_def (L := fun i s ↦ i ∈ Far A 𝒜 q s) (H := fun i t ↦ A i (above t q) 𝒜) hS hX h1
        h3))).of_iff fun _ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩
  obtain ⟨n, -, hn, hnt⟩ := exists_natSeq hR 0 fun j u ↦ by
    have hb {s : Finset ℕ} : (∀ a ∈ s, a < u) ↔ s ∈ (Finset.range u).powerset := by
      simp [Finset.subset_iff]
    have e1 : ∀ᶠ v in atTop, ∀ l ∈ Finset.range (j + 1), Window (inside q.Z (T l)) j u v :=
      (eventually_all_finset _).mpr fun l _ ↦
        eventually_atTop.mpr (Big.exists_window (hTP l) j u)
    have e2 : ∀ᶠ v in atTop, ∀ s ∈ (Finset.range u).powerset, s ∈ q.S → ∀ i ∈ X, v ≤ i →
        i ∈ Far A 𝒜 q s := by
      refine (eventually_all_finset _).mpr fun s _ ↦ ?_
      by_cases hs : s ∈ q.S
      · obtain ⟨k, hk⟩ := hXq s hs
        exact eventually_atTop.mpr ⟨k, fun v hv _ i hi hvi ↦ hk i hi (hv.trans hvi)⟩
      · exact .of_forall fun _ h ↦ (hs h).elim
    have e3 : ∀ᶠ v in atTop, ∀ s ∈ (Finset.range u).powerset, ∀ i ∈ Finset.range u,
        i ∈ Far A 𝒜 q s → ∀ t ∈ q.S, Ext s t → t ≠ s → (∀ a ∈ t, a ∉ s → v ≤ a) →
          A i (above t q) 𝒜 := by
      refine (eventually_all_finset _).mpr fun s _ ↦ (eventually_all_finset _).mpr fun i _ ↦ ?_
      by_cases hi : i ∈ Far A 𝒜 q s
      · obtain ⟨k, hk⟩ := hi
        exact eventually_atTop.mpr ⟨k, fun v hv _ t ht h1 h2 h3 ↦ hk t ht h1 h2
          fun a ha has ↦ hv.trans (h3 a ha has)⟩
      · exact .of_forall fun _ h ↦ (hi h).elim
    obtain ⟨v, h0, h1, h2, h3⟩ := ((eventually_gt_atTop u).and (e1.and (e2.and e3))).exists
    exact ⟨v, h0, fun l hl ↦ h1 l (Finset.mem_range.mpr (by omega)),
      fun s hs hsu ↦ h2 s (hb.mp hsu) hs,
      fun s _ hsu i hi ↦ h3 s (hb.mp hsu) i (Finset.mem_range.mpr hi)⟩
  exact ⟨n, hn, hnt⟩

/-- The pruned pair is good for the same promise. -/
theorem pruned_good (hq : Good V q 𝒜) {T : ℕ → Set ℕ}
    (hTA : ∀ A ∈ fam 𝒜, ∃ k, ∀ j ≥ k, ¬ Pos q.Z (T j ∩ A)) {n : ℕ → ℕ} (hn : StrictMono n)
    (hw : ∀ j l, l ≤ j → Window (inside q.Z (T l)) j (n j) (n (j + 1)))
    (hnt : Term V (fun ρ ↦ n (de ℕ (ρ 0)))) (c w₀ : ℕ) : Good V (pruned q o n c w₀) 𝒜 := by
  refine ⟨pruned_real hq.real hnt c w₀, hq.rows, wide_of_tests (T := T) (fun z hz ↦
    hq.nonempty z hz.1) (fun l ↦ pos_of_windows fun k m ↦ ?_) fun A hA ↦ ?_,
      fun z hz ↦ hq.nonempty z hz.1⟩
  · refine ⟨_, 4 * (max w₀ (max l (max k m))) + c + 2, _, _, by omega, ?_, hw _ l (by omega),
      fun z hz h ↦ ⟨hz, _, le_max_left _ _, h⟩⟩
    exact (show m ≤ 4 * (max w₀ (max l (max k m))) + c + 2 by omega).trans hn.le_apply
  · obtain ⟨k, hk⟩ := hTA A hA
    exact ⟨k, fun j hj hp ↦ hk j hj (Big.mono hp fun z hz ↦ ⟨hz.1.1, hz.2⟩)⟩

/-- The property holds for the pruned condition at the numbers in the intervals with index `c`
modulo four. -/
theorem pruned_holds (hA : Forced V A) (hqo : Cond q o) {n : ℕ → ℕ} {X : Set ℕ} {T : ℕ → Set ℕ}
    (hn : ∀ j, Deals A 𝒜 q T X j (n j) (n (j + 1))) {c w₀ : ℕ}
    (hg : Good V (pruned q o n c w₀) 𝒜)
    (ho : ∀ a ∈ o, a < n (4 * w₀ + c + 2)) (hi : i ∈ X) {w : ℕ} (hw : w₀ ≤ w)
    (h1 : n (4 * w + c + 4) ≤ i) (h2 : i < n (4 * w + c + 5)) : A i (pruned q o n c w₀) 𝒜 := by
  have hmono : StrictMono n := strictMono_nat_of_lt_succ fun j ↦ (hn j).lt
  refine hA.dense hg fun r ℬ u hr hru hrq hs ↦ ?_
  obtain ⟨t, ht, b, hbt, hb, hbu⟩ := hru.exists_longer (n (4 * w + c + 3))
  have hot := hqo.ext t (hrq.sub ht).1
  have hsq : initial t (n (4 * w + c + 3)) ∈ q.S := (hrq.sub ht).2.2 _ (by omega)
  have hsu : ∀ a ∈ initial t (n (4 * w + c + 3)), a < n (4 * w + c + 3) :=
    fun a ha ↦ (mem_initial.mp ha).2
  have hge : ∀ a ∈ t, a ∉ initial t (n (4 * w + c + 3)) → n (4 * w + c + 6) ≤ a := by
    intro a ha hna
    have hna : n (4 * w + c + 3) ≤ a := not_lt.mp fun h ↦ hna (mem_initial.mpr ⟨ha, h⟩)
    have hao : a ∉ o := fun h ↦ absurd ((ho a h).trans_le (hmono.monotone (by omega)))
      (not_lt.mpr hna)
    obtain ⟨v, -, hv1, hv2⟩ := (hrq.sub ht).2.1 a ha hao
    have := hmono.lt_iff_lt.mp (hna.trans_lt hv2)
    exact (hmono.monotone (by omega)).trans hv1
  have hst : Ext (initial t (n (4 * w + c + 3))) t := by
    refine ⟨Finset.filter_subset _ _, fun a ha hna c' hc' ↦ ?_⟩
    exact (hsu c' hc').trans_le (not_lt.mp fun h ↦ hna (mem_initial.mpr ⟨ha, h⟩))
  have hne : t ≠ initial t (n (4 * w + c + 3)) := fun h ↦
    absurd (hsu b (h ▸ hbt)) (not_lt.mpr hb)
  have hAt : A i (above t q) 𝒜 := by
    refine (hn (4 * w + c + 5)).holds _ hsq (fun a ha ↦ (hsu a ha).trans (hmono (by omega))) i h2
      ((hn (4 * w + c + 3)).late _ hsq hsu i hi h1) t (hrq.sub ht).1 hst hne hge
  exact ⟨_, ℬ, t, hr.above t, hru.above ht, above_le t r, fun _ h ↦ h,
    hA.mono hAt (hr.above t) (above_mono (hrq.trans (pruned_le q o n c w₀)) t) hs⟩

/-- If the pairs which are ready for a property are dense below a pair, then some extension has the
property for all numbers in a member of the P-point. -/
theorem exists_holds (hA : Forced V A) (hu : IsPPointIn V U) (hp : Good V p 𝒜) (hpo : Cond p o)
    (h : ∀ r ℬ u, Good V r ℬ → Cond r u → Below' r p → 𝒜 ⊆ ℬ →
      ∃ d 𝒞 t, Good V d 𝒞 ∧ Cond d t ∧ Below' d r ∧ ℬ ⊆ 𝒞 ∧ Ready U A d 𝒞) :
    ∃ q ℬ t, Good V q ℬ ∧ Cond q t ∧ Below' q p ∧ 𝒜 ⊆ ℬ ∧
      ∃ X, st X ∈ U ∧ ∀ i ∈ X, A i q ℬ := by
  obtain ⟨p', 𝒜', o, hp', hpo', hle, hs, hY⟩ := h p 𝒜 _ hp hpo (.refl p) fun _ h ↦ h
  have hD : DefinablePred V fun ρ ↦ Ready U A (dp (ρ 1)) (ρ 2) :=
    app_pre (hA.ready hu.mem) (.dp (.var 1)) (.var 2)
  obtain ⟨q, ℰ, hq, hqo, hqp, hsE, hqs⟩ := AlmostDisjointness.exists_skeleton
    (𝒳 := fun _ _ ↦ True) (R := fun _ ↦ Ready U A) (D := fun _ ↦ Ready U A) (.prop' _) hD hD
    (fun _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ h ↦ h)
    (fun _ d ℬ t hd h hdt ↦ h.mono hA hu hdt (hd.above t) (hdt.above hdt.stem) (above_le t d)
      fun _ h ↦ h) hp' trivial hpo' fun q ℬ s _ hq hsB hqs hqp ↦ by
        obtain ⟨d, 𝒞, t, hd, hdt, hdq, hs', h⟩ := h q ℬ s hq hqs (hqp.trans hle)
          fun a ha ↦ hsB (hs ha)
        exact ⟨d, 𝒞, t, hd, h, hs', hdt, hdq⟩
  have hready : ∀ s ∈ q.S, Ready U A (above s q) ℰ := fun s hs ↦ by
    by_cases hso : s = o
    · subst hso
      exact hY.mono hA hu hpo' (hq.above s) (hqo.above hs) ((above_le s q).trans hqp) hsE
    · obtain ⟨d, 𝒞, -, hd, hsC, hds, hle⟩ := hqs s hs hso
      exact hd.mono hA hu hds (hq.above s) (hqo.above hs) hle hsC
  obtain ⟨X, hX, hXF⟩ := st_pseudo hu (F := fun s ↦ {i | s ∈ q.S → i ∈ Far A ℰ q s}) (by
      have h1 : DefinablePred V fun ρ ↦ de ℕ (ρ 0) ∈ Far A ℰ q (de (Finset ℕ) (ρ 1)) :=
        hA.far (.const hq.rows.mem) (.const hq.real) (.ofDef (.var 0))
      exact (Term.mem (.ofDef (.var 1)) (.const hq.real.S)).imp h1) fun s ↦ by
    by_cases hs : s ∈ q.S
    · convert (hready s hs).far hA hu hq hqo hs using 2
      ext i
      simp [hs]
    · convert st_tail hu 0 using 2
      ext i
      simp [hs]
  have hXr : Real V X := hu.mem_model hX
  obtain ⟨T, hT, hTP, hTA⟩ := hq.rows.exists_tests (positivity hq.nonempty)
    (definable_pos (.const hq.real.Z) (.ofDef (.var 0))) hq.wide
  obtain ⟨n, hn, hnt⟩ := AlmostDisjointness.exists_partition hA hq (T := T) hT hTP hXr
    fun s hs ↦ let ⟨k, hk⟩ := hXF s; ⟨k, fun i hi hki ↦ hk i hi hki hs⟩
  have hmono : StrictMono n := strictMono_nat_of_lt_succ fun j ↦ (hn j).lt
  obtain ⟨c, hc⟩ := exists_residue hu hmono hnt
  obtain ⟨w₀, hw₀⟩ := exists_bound o
  have ho : ∀ a ∈ o, a < n (4 * w₀ + c + 2) := fun a ha ↦ (hw₀ a ha).trans_le
    ((show w₀ ≤ 4 * w₀ + c + 2 by omega).trans hmono.le_apply)
  have hg : Good V (pruned q o n c w₀) ℰ :=
    pruned_good hq hTA hmono (fun j ↦ (hn j).window) hnt c w₀
  refine ⟨pruned q o n c w₀, ℰ, o, hg, pruned_cond hqo hmono
    (fun j ↦ window_mono ((hn j).window 0 (Nat.zero_le _)) fun _ h ↦ h.1) ho,
      ((pruned_le q o n c w₀).trans hqp).trans hle, fun a ha ↦ hsE (hs ha), _,
        st_inter hu (st_inter hu hX hc) (st_tail hu (n (4 * w₀ + c + 4))), ?_⟩
  rintro i ⟨⟨hiX, w, h1, h2⟩, h3⟩
  have := hmono.lt_iff_lt.mp (lt_of_le_of_lt h3 h2)
  obtain ⟨v, rfl⟩ : ∃ v, w = v + 1 := ⟨w - 1, by omega⟩
  exact pruned_holds hA hqo hn hg ho hiX (w := v) (by omega)
    (by rwa [show 4 * v + c + 4 = 4 * (v + 1) + c by omega])
    (by rwa [show 4 * v + c + 5 = 4 * (v + 1) + c + 1 by omega])

/-- **Decisions along a P-point.** One of two properties which are together dense holds for some
extension at all numbers in a member of the P-point. -/
theorem exists_decided (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hu : IsPPointIn V U) (hp : Good V p 𝒜) (hpo : Cond p o) :
    ∃ q ℬ t, Good V q ℬ ∧ Cond q t ∧ Below' q p ∧ 𝒜 ⊆ ℬ ∧ ∃ X, st X ∈ U ∧
      ((∀ i ∈ X, A i q ℬ) ∨ ∀ i ∈ X, B i q ℬ) := by
  by_cases h : ∀ r ℬ u, Good V r ℬ → Cond r u → Below' r p → 𝒜 ⊆ ℬ →
      ∃ d 𝒞 t, Good V d 𝒞 ∧ Cond d t ∧ Below' d r ∧ ℬ ⊆ 𝒞 ∧ Ready U A d 𝒞
  · obtain ⟨q, ℬ, t, h1, h2, h3, h4, X, hX, h5⟩ := exists_holds hA hu hp hpo h
    exact ⟨q, ℬ, t, h1, h2, h3, h4, X, hX, .inl h5⟩
  push Not at h
  obtain ⟨r, ℬ, u, hr, hru, hrp, hs, hn⟩ := h
  obtain ⟨q, 𝒞, t, h1, h2, h3, h4, X, hX, h5⟩ := exists_holds hB hu hr hru
    fun r' ℬ' u' hr' hru' hle hs' ↦ by
      obtain ⟨d, 𝒟, hd, hdo, hdr, hs'', h⟩ := exists_ready hA hB hAB hu hr' hru'
      exact ⟨d, 𝒟, u', hd, hdo, hdr, hs'', h.resolve_left
        (hn d 𝒟 u' hd hdo (hdr.trans hle) fun a ha ↦ hs'' (hs' ha))⟩
  exact ⟨q, 𝒞, t, h1, h2, h3.trans hrp, fun a ha ↦ h4 (hs ha), X, hX, .inr h5⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
