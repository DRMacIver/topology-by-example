/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Conditions

/-!
# Fusion along windows

In one step of a fusion we choose a finite family of large norm beyond a number `w` and a number
`w'` above it. The nodes below `w` are kept, and each of them gets a new node below `w'` inside each
member of the finite family. The union of the finite families, together with the nodes which
are kept for ever, is a condition below all conditions of the sequence. The same holds
if only infinitely many of the windows are used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

open FilterMiller

variable {p q r C : Pre} {o s t u x z : Finset ℕ} {w w' m i j : ℕ}

/-- The finite set `z` is used in the window from `w` to `w'`: it contains steps for all nodes
below `w`. -/
def Used (p : Pre) (w : ℕ) (p' : Pre) (w' : ℕ) (z : Finset ℕ) : Prop :=
  z ∈ p.Z ∧ z.Nonempty ∧ (∀ a ∈ z, w ≤ a ∧ a < w') ∧
    ∀ t ∈ p.S, (∀ a ∈ t, a < w) → ∃ x ⊆ z, x.Nonempty ∧ t ∪ x ∈ p'.S

/-- One step of a fusion, with a window of norm `m`. -/
structure Step (m : ℕ) (p : Pre) (w : ℕ) (p' : Pre) (w' : ℕ) : Prop where
  lt : w < w'
  ref : ∀ z ∈ p'.Z, ∃ y ∈ p.Z, y ⊆ z
  sub : p'.S ⊆ p.S
  keep : ∀ t ∈ p.S, (∀ a ∈ t, a < w) → t ∈ p'.S
  window : ∃ b F, w ≤ b ∧ Nor m b (fam F) ∧ ∀ n ∈ F, (∀ a ∈ fs n, b ≤ a) ∧ Used p w p' w' (fs n)
  tidy : Tidy w' p'

/-- The steps of a fusion respect the order. -/
theorem Step.le (h : Step m p w q w') : FLe q p := ⟨⟨0, fun z hz _ ↦ h.ref z hz⟩, h.sub⟩

/-- **The existence of a step.** Let a class of pairs be closed under the operations on parts, and
suppose that each condition in the class has an extension in the class with the same stem and with
the property `D`, which may depend on the end of the window. Then there is a step after which
all parts have this property, and the new nodes with their properties can be restricted by
any test which keeps a large norm. -/
theorem exists_step {K : Pre → Prop} {D : ℕ → Finset ℕ → Pre → Prop}
    (hcl : OpClosed K)
    (hopen : ∀ w t C C', K C → K C' → FCond C t → FCond C' t → FLe C' C → D w t C → D w t C')
    (hdense : ∀ w t C, K C → FCond C t → ∃ C', K C' ∧ FCond C' t ∧ FLe C' C ∧ D w t C')
    (hK : K p) (h : FCond p o) (ho : ∀ a ∈ o, a < w) (m M : ℕ)
    (G : Pre → ℕ → Prop)
    (hG : ∀ q w' b N (y : Finset ℕ → Finset ℕ → Finset ℕ), K q → FCond q o → FLe q p → w ≤ b →
      Nor M b N → (∀ z ∈ N, z ∈ p.Z ∧ z.Nonempty ∧ ∀ a ∈ z, b ≤ a ∧ a < w') → w < w' →
      (∀ t ∈ p.S, (∀ a ∈ t, a < w) → ∀ z ∈ N, y t z ⊆ z ∧ (y t z).Nonempty) →
      (∀ u, (∀ a ∈ u, a < w') → (u ∈ q.S ↔ (u ∈ p.S ∧ ∀ a ∈ u, a < w) ∨
        ∃ t ∈ p.S, (∀ a ∈ t, a < w) ∧ ∃ z ∈ N, u = t ∪ y t z)) →
      (∀ t ∈ q.S, (∀ a ∈ t, a < w') → D w' t (part t w' q)) →
      ∃ N' ⊆ N, Nor m b N' ∧ ∀ q', FCond q' o → FLe q' q →
        (∀ u, (∀ a ∈ u, a < w') → (u ∈ q'.S ↔ (u ∈ p.S ∧ ∀ a ∈ u, a < w) ∨
          ∃ t ∈ p.S, (∀ a ∈ t, a < w) ∧ ∃ z ∈ N', u = t ∪ y t z)) → G q' w') :
    ∃ q w', K q ∧ FCond q o ∧ Step m p w q w' ∧ G q w' ∧
      ∀ t ∈ q.S, (∀ a ∈ t, a < w') → D w' t (part t w' q) := by
  classical
  -- the nodes below `w`, and a common bound for their steps
  let T := (Finset.range w).powerset.filter (· ∈ p.S)
  have hT {t : Finset ℕ} : t ∈ T ↔ t ∈ p.S ∧ ∀ a ∈ t, a < w := by
    simp only [T, Finset.mem_filter, Finset.mem_powerset, Finset.subset_iff, Finset.mem_range]
    exact and_comm
  choose! β hβ using h.step
  obtain ⟨b, hb, N, hN, hN', hn⟩ := h.good M (max w (T.sup β))
  have hwb : w ≤ b := (le_max_left _ _).trans hb
  choose! y hy hy0 hyb hyS using fun t (ht : t ∈ p.S) z (hz : z ∈ p.Z ∧ ∀ a ∈ z, β t ≤ a) ↦
    hβ t ht z hz.1 hz.2
  have hz {t z} (ht : t ∈ T) (hz : z ∈ N) : z ∈ p.Z ∧ ∀ a ∈ z, β t ≤ a := ⟨hN z hz, fun a ha ↦
    ((Finset.le_sup ht).trans ((le_max_right _ _).trans hb)).trans ((hN' z hz).2 a ha)⟩
  obtain ⟨w₀, hw₀⟩ := exists_bound (N.biUnion id)
  let w' := max w₀ (w + 1)
  have hww : w < w' := (Nat.lt_succ_self w).trans_le (le_max_right _ _)
  have hzw {z} (hz : z ∈ N) (a) (ha : a ∈ z) : a < w' :=
    (hw₀ a (Finset.mem_biUnion.mpr ⟨z, hz, ha⟩)).trans_le (le_max_left _ _)
  -- restriction to finitely many nodes below `w'`
  let new (N : Finset (Finset ℕ)) := T ∪ (T ×ˢ N).image fun x ↦ x.1 ∪ y x.1 x.2
  have hnew {N' u} : u ∈ new N' ↔ (u ∈ p.S ∧ ∀ a ∈ u, a < w) ∨
      ∃ t ∈ p.S, (∀ a ∈ t, a < w) ∧ ∃ z ∈ N', u = t ∪ y t z := by
    simp only [new, Finset.mem_union, Finset.mem_image, Finset.mem_product, Prod.exists, hT]
    refine or_congr .rfl ⟨?_, ?_⟩
    · rintro ⟨t, z, ⟨⟨h1, h2⟩, h3⟩, rfl⟩
      exact ⟨t, h1, h2, z, h3, rfl⟩
    · rintro ⟨t, h1, h2, z, h3, rfl⟩
      exact ⟨t, z, ⟨⟨h1, h2⟩, h3⟩, rfl⟩
  have hnewS {N'} (hs : N' ⊆ N) {u} (hu : u ∈ new N') : u ∈ p.S ∧ ∀ a ∈ u, a < w' := by
    rcases hnew.mp hu with hu | ⟨t, ht, htw, z, hzN, rfl⟩
    · exact ⟨hu.1, fun a ha ↦ (hu.2 a ha).trans hww⟩
    · have h1 := hz (hT.mpr ⟨ht, htw⟩) (hs hzN)
      refine ⟨hyS t ht z h1, fun a ha ↦ ?_⟩
      rcases Finset.mem_union.mp ha with ha | ha
      exacts [(htw a ha).trans hww, hzw (hs hzN) a (hy t ht z h1 ha)]
  have hoT {N'} : o ∈ new N' := hnew.mpr (.inl ⟨h.stem, ho⟩)
  have how : ∀ a ∈ o, a < w' := fun a ha ↦ (ho a ha).trans hww
  have hmem {N'} {q : Pre} {u} (hu : ∀ a ∈ u, a < w') :
      u ∈ (restrict (new N') w' q).S ↔ u ∈ q.S ∧ u ∈ new N' := by
    change u ∈ q.S ∧ low w' u ∈ _ ↔ _
    rw [low_eq hu]
  obtain ⟨q, hqK, hq, hqp, hqt, hqs, hqD⟩ := exists_treat (D := D w') hcl (hopen w')
    (hdense w') (hcl.restrict p (new N) w' hK) (h.restrict how hoT) how
      (tidy_restrict fun t ht ↦ (hnewS subset_rfl ht).1)
  have hqn (u) (hu : ∀ a ∈ u, a < w') : u ∈ q.S ↔ u ∈ new N := by
    rw [hqs u hu, hmem hu]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨(hnewS subset_rfl h).1, h⟩⟩
  have hqp' := hqp.trans (restrict_fle _ _ _)
  obtain ⟨N', hNN, hn', hG'⟩ := hG q w' b N y hqK hq hqp' hwb hn (fun z hz ↦ ⟨hN z hz, (hN' z hz).1,
    fun a ha ↦ ⟨(hN' z hz).2 a ha, hzw hz a ha⟩⟩) hww (fun t ht htw z hzN ↦
      ⟨hy t ht z (hz (hT.mpr ⟨ht, htw⟩) hzN), hy0 t ht z (hz (hT.mpr ⟨ht, htw⟩) hzN)⟩)
    (fun u hu ↦ (hqn u hu).trans hnew) hqD
  have hsub {u} (hu : u ∈ new N') : u ∈ new N := by
    rcases hnew.mp hu with hu | ⟨t, ht, htw, z, hz, rfl⟩
    exacts [hnew.mpr (.inl hu), hnew.mpr (.inr ⟨t, ht, htw, z, hNN hz, rfl⟩)]
  have hr := hq.restrict how (hoT (N' := N'))
  have hrn (u) (hu : ∀ a ∈ u, a < w') : u ∈ (restrict (new N') w' q).S ↔ u ∈ new N' := by
    rw [hmem hu, hqn u hu]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hsub h, h⟩⟩
  -- remove early members of the family
  obtain ⟨c, hc⟩ := ((restrict_fle (new N') w' q).trans hqp').exists_trim
  have hr' := hr.trim c
  have hrq := (trim_fle c _).trans (restrict_fle (new N') w' q)
  have hrK := hcl.trim _ c (hcl.restrict _ (new N') w' hqK)
  refine ⟨trim c (restrict (new N') w' q), w', hrK, hr',
    ⟨hww, hc, (hrq.trans hqp').sub, fun t ht htw ↦
      (hrn t fun a ha ↦ (htw a ha).trans hww).mpr (hnew.mpr (.inl ⟨ht, htw⟩)), ?_, ?_⟩,
    hG' _ hr' hrq fun u hu ↦ (hrn u hu).trans hnew, fun t ht htw ↦ ?_⟩
  · obtain ⟨F, rfl⟩ := exists_fam N'
    refine ⟨b, F, hwb, hn', fun n hn ↦ ?_⟩
    have hnF : fs n ∈ N := hNN (by simpa using hn)
    refine ⟨(hN' _ hnF).2, hN _ hnF, (hN' _ hnF).1, fun a ha ↦
      ⟨hwb.trans ((hN' _ hnF).2 a ha), hzw hnF a ha⟩, fun t ht htw ↦ ?_⟩
    have h1 := hz (hT.mpr ⟨ht, htw⟩) hnF
    refine ⟨y t (fs n), hy t ht _ h1, hy0 t ht _ h1, (hrn _ fun a ha ↦ ?_).mpr
      (hnew.mpr (.inr ⟨t, ht, htw, _, by simpa using hn, rfl⟩))⟩
    rcases Finset.mem_union.mp ha with ha | ha
    exacts [(htw a ha).trans hww, hzw hnF a (hy t ht _ h1 ha)]
  · exact tidy_restrict fun t ht ↦ (hqn t (hnewS hNN ht).2).mpr (hsub ht)
  · have htq := hrq.sub ht
    exact hopen w' t _ _ (hcl.part _ _ _ hqK) (hcl.part _ _ _ hrK) (hq.part htq htw)
      (hr'.part ht htw) (hrq.part t w') (hqD t htq htw)

/-! ### The limit -/

/-- A sequence of steps of a fusion with stem `o`. -/
structure IsFusion (o : Finset ℕ) (P : ℕ → Pre) (w : ℕ → ℕ) : Prop where
  cond : ∀ i, FCond (P i) o
  stem_lt : ∀ a ∈ o, a < w 0
  step : ∀ i, Step i (P i) (w i) (P (i + 1)) (w (i + 1))

/-- The limit of a fusion which uses only the windows with numbers in `I`. -/
def limit (P : ℕ → Pre) (w : ℕ → ℕ) (o : Finset ℕ) (I : Set ℕ) : Pre :=
  ⟨{z | ∃ i ∈ I, Used (P i) (w i) (P (i + 1)) (w (i + 1)) z},
    {s | (∀ i, s ∈ (P i).S) ∧ ∀ a ∈ s, a ∉ o → ∃ i ∈ I, w i ≤ a ∧ a < w (i + 1)}⟩

namespace IsFusion

variable {P : ℕ → Pre} {w : ℕ → ℕ} {I : Set ℕ} (h : IsFusion o P w)
include h

/-- The bounds increase. -/
theorem strictMono : StrictMono w := strictMono_nat_of_lt_succ fun i ↦ (h.step i).lt

/-- The nodes decrease. -/
theorem sub (hij : i ≤ j) : (P j).S ⊆ (P i).S := by
  induction j, hij using Nat.le_induction with
  | base => exact subset_rfl
  | succ j _ ih => exact (h.step j).sub.trans ih

/-- The members of later families contain members of earlier ones. -/
theorem ref (hij : i ≤ j) (hz : z ∈ (P j).Z) : ∃ y ∈ (P i).Z, y ⊆ z := by
  induction j, hij using Nat.le_induction generalizing z with
  | base => exact ⟨z, hz, subset_rfl⟩
  | succ j _ ih =>
    obtain ⟨y, hy, hyz⟩ := (h.step j).ref z hz
    obtain ⟨x, hx, hxy⟩ := ih hy
    exact ⟨x, hx, hxy.trans hyz⟩

/-- The conditions decrease. -/
theorem le (hij : i ≤ j) : FLe (P j) (P i) :=
  ⟨⟨0, fun _ hz _ ↦ h.ref hij hz⟩, h.sub hij⟩

/-- Nodes below the bound of a stage are never removed. -/
theorem mem_of_lt (hs : s ∈ (P i).S) (hsw : ∀ a ∈ s, a < w i) (j : ℕ) : s ∈ (P j).S := by
  rcases le_total j i with hij | hij
  · exact h.sub hij hs
  · induction j, hij using Nat.le_induction with
    | base => exact hs
    | succ j hj ih =>
      exact (h.step j).keep s ih fun a ha ↦ (hsw a ha).trans_le (h.strictMono.monotone hj)

/-- The limit is below all conditions of the sequence. -/
theorem limit_le (I : Set ℕ) (i : ℕ) : FLe (limit P w o I) (P i) := by
  refine ⟨⟨w i, fun z hz hge ↦ ?_⟩, fun s hs ↦ hs.1 i⟩
  obtain ⟨j, -, hz, ⟨a, ha⟩, hzw, -⟩ := hz
  exact h.ref (Nat.lt_succ_iff.mp (h.strictMono.lt_iff_lt.mp ((hge a ha).trans_lt (hzw a ha).2))) hz

/-- **The limit of a fusion is a condition.** -/
theorem limit_cond (hI : ∀ n, ∃ i ∈ I, n ≤ i) : FCond (limit P w o I) o where
  good m b₀ := by
    obtain ⟨i, hi, hge⟩ := hI (max m b₀)
    obtain ⟨b, F, hb, hn, hF⟩ := (h.step i).window
    refine ⟨b, ((le_max_right _ _).trans hge).trans (h.strictMono.le_apply.trans hb), fam F,
      fun z hz ↦ ⟨i, hi, ?_⟩, fun z hz ↦ ?_, hn.anti ((le_max_left _ _).trans hge)⟩
    · simpa using (hF _ (mem_fam.mp hz)).2
    · have := hF _ (mem_fam.mp hz)
      rw [fs_code] at this
      exact ⟨this.2.2.1, this.1⟩
  stem := ⟨fun i ↦ (h.cond i).stem, fun a ha hn ↦ (hn ha).elim⟩
  ext s hs := (h.cond 0).ext s (hs.1 0)
  step s hs := by
    obtain ⟨c, hc⟩ := exists_bound s
    refine ⟨w c, fun z ⟨j, hj, hz, h0, hzw, hx⟩ hge ↦ ?_⟩
    obtain ⟨a, ha⟩ := h0
    have hcj : c ≤ j := Nat.lt_succ_iff.mp (h.strictMono.lt_iff_lt.mp
      ((hge a ha).trans_lt (hzw a ha).2))
    have hsw : ∀ a ∈ s, a < w j := fun a ha ↦
      (hc a ha).trans_le (hcj.trans h.strictMono.le_apply)
    obtain ⟨x, hxz, hx0, hS⟩ := hx s (hs.1 j) hsw
    refine ⟨x, hxz, hx0, fun a ha b hb ↦ (hsw a ha).trans_le (hzw b (hxz hb)).1, fun i ↦
      h.mem_of_lt hS (fun a ha ↦ ?_) i, fun a ha hao ↦ ?_⟩ <;>
    rcases Finset.mem_union.mp ha with ha | ha
    exacts [(hsw a ha).trans (h.step j).lt, (hzw a (hxz ha)).2, hs.2 a ha hao,
      ⟨j, hj, hzw a (hxz ha)⟩]

/-- The part of a node of the limit below a bound is a node. -/
theorem low_mem (hs : s ∈ (limit P w o I).S) (i : ℕ) : low (w (i + 1)) s ∈ (limit P w o I).S :=
  ⟨fun j ↦ h.mem_of_lt ((h.step i).tidy s (hs.1 (i + 1))) (fun _ ↦ lt_of_mem_low) j,
    fun a ha ↦ hs.2 a (mem_low.mp ha).1⟩

end IsFusion

end TopologyByExample.Forcing.FiniteNorm
