/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Recursion
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.RandomGuess.CodeGeneric

/-!
# Existence of runs

For each table and each sequence of conditions in the submodel there is a run of the construction
which begins below a late condition of the sequence. The trees of the run form an arithmetical
sequence in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

section Families

variable {𝒩 𝒩' : Set (Set ℕ)} {l : ℕ → ℕ} {O : ℕ → List ℕ → Finset ℕ}
  {R : ℕ → ℕ → List ℕ → Set Str} {e w : ℕ → ℕ → ℕ}

/-- Larger families contain the same sequences of trees. -/
theorem ReadsSeq.mono (h : ReadsSeq 𝒩 l O R e w) (hs : 𝒩 ⊆ 𝒩') : ReadsSeq 𝒩' l O R e w :=
  ⟨h.reads, h.length, hs h.arO, hs h.arR, hs h.arE⟩

/-- Arithmetical parts of sequences of trees are sequences of trees. -/
theorem ReadsSeq.part (h : ReadsSeq 𝒩 l O R e w) (h𝒩 : ArithClosed 𝒩) {I : ℕ → ℕ}
    (hI : Ar 𝒩 fun p : ℕ × ℕ ↦ I p.1 = p.2) : ReadsSeq 𝒩 l (fun n ↦ O (I n)) (fun n ↦ R (I n))
      (fun n ↦ e (I n)) (fun n ↦ w (I n)) := by
  obtain ⟨J, hJ, hJI⟩ : ∃ J : ℕ × ℕ → Prop, Ar 𝒩 J ∧ ∀ n i, I n = i ↔ J (n, i) :=
    ⟨_, hI, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨F, hF, hFO⟩ : ∃ F : ℕ × List ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ i t d, d ∈ O i t ↔ F (i, t, d) :=
    ⟨_, h.arO, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨G, hG, hGR⟩ : ∃ G : (ℕ × ℕ) × List ℕ × Str → Prop, Ar 𝒩 G ∧
    ∀ i j v σ, σ ∈ R i j v ↔ G ((i, j), v, σ) := ⟨_, h.arR, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hEe⟩ : ∃ E : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 E ∧ ∀ i j v, e i j = v ↔ E ((i, j), v) :=
    ⟨_, h.arE, fun _ _ _ ↦ Iff.rfl⟩
  refine ⟨fun n ↦ h.reads _, fun n ↦ h.length _, ?_, ?_, ?_⟩
  · have : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ ∃ i, J (p.1, i) ∧ F (i, p.2.1, p.2.2) := by
      arith h𝒩 [hJ, hF]
    exact this.of_iff fun p ↦ by simp only [← hJI, hFO, exists_eq_left']
  · have : Ar 𝒩 fun p : (ℕ × ℕ) × List ℕ × Str ↦
        ∃ i, J (p.1.1, i) ∧ G ((i, p.1.2), p.2.1, p.2.2) := by
      arith h𝒩 [hJ, hG]
    exact this.of_iff fun p ↦ by simp only [← hJI, hGR, exists_eq_left']
  · have : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ ∃ i, J (p.1.1, i) ∧ E ((i, p.1.2), p.2) := by
      arith h𝒩 [hJ, hE]
    exact this.of_iff fun p ↦ by simp only [← hJI, hEe, exists_eq_left']

/-- Initial segments of a point of given lengths are arithmetical. -/
theorem ar_seg_eq (h𝒩 : ArithClosed 𝒩) {x : ℕ → Bool} (hx : Ar 𝒩 fun n ↦ x n = true)
    (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × Str ↦ seg x (l p.1) = p.2 := by
  obtain ⟨E, hE, hEl⟩ : ∃ E : ℕ × ℕ → Prop, Ar 𝒩 E ∧ ∀ m v, l m = v ↔ E (m, v) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQx⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ n σ, σ = seg x σ.length ↔ Q (n, σ) :=
    ⟨_, RandomGuess.ar_seg h𝒩 (z := fun _ ↦ x)
      (hx.comp h𝒩 (f := fun p : ℕ × ℕ ↦ p.2) (by arith h𝒩)), fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × Str ↦ E (p.1, p.2.length) ∧ Q (p.1, p.2) := by
    arith h𝒩 [hE, hQ]
  refine this.of_iff fun ⟨j, σ⟩ ↦ ?_
  rw [← hEl, ← hQx]
  constructor
  · rintro ⟨h1, h2⟩
    exact (congrArg (seg x) h1).trans h2.symm
  · intro (h1 : seg x (l j) = σ)
    have h2 : l j = σ.length := by rw [← h1, length_seg]
    exact ⟨h2, by rw [← h2, h1]⟩

/-- It is arithmetical that a point is not heavy. -/
theorem ReadsSeq.ar_light (h : ReadsSeq 𝒩 l O R e w) (h𝒩 : ArithClosed 𝒩) {x : ℕ → Bool}
    (hx : Ar 𝒩 fun n ↦ x n = true) (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ ∀ j ≥ p.2, ¬ Heavy (O p.1) (R p.1) (e p.1) j j (seg x (l j)) := by
  obtain ⟨H, hH, hHh⟩ : ∃ H : ℕ × ℕ × ℕ × Str → Prop, Ar 𝒩 H ∧
    ∀ L i j σ, Heavy (O L) (R L) (e L) i j σ ↔ H (L, i, j, σ) :=
      ⟨_, h.ar_heavy h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQx⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ j σ, seg x (l j) = σ ↔ Q (j, σ) :=
    ⟨_, ar_seg_eq h𝒩 hx hl, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∀ j ≥ p.2, ∃ σ, Q (j, σ) ∧ ¬ H (p.1, j, j, σ) := by
    arith h𝒩 [hH, hQ]
  exact this.of_iff fun p ↦ by simp only [← hQx, ← hHh, exists_eq_left']

end Families

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N r G₀ : ZFSet.{u}} {l : ℕ → ℕ} {x : ℕ → Bool}

namespace Setting

variable (h : Setting D V T Y H θ N l)

include h

/-- **Runs of the construction exist.** -/
theorem exists_run (hx : Covers (reals N) l x) (hxV : Ar (reals V) fun n ↦ x n = true)
    (hr : r ∈ N) (hrs : ∀ L : ℕ, ∃ p ∈ D.conds V T Y, ZFSet.pair (zfNat L) p ∈ r)
    (hru : ∀ (L : ℕ) p p', ZFSet.pair (zfNat L) p ∈ r → ZFSet.pair (zfNat L) p' ∈ r → p = p')
    (hG₀ : G₀ ∈ N) {e₀ : ℕ} (hG₀t : IsTable l e₀ (D.poset h.sub h.T_mem h.Y_mem) G₀) (m₀ : ℕ) :
    ∃ (S F b G : ℕ → ZFSet.{u}) (L lv c : ℕ → ℕ), Run h x S F b G L lv c ∧
      ReadsSeq (reals V) l (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
        (fun n ↦ levs l (c n) (S n) (F n)) (fun n ↦ readWidth (c n) (c n)) ∧
      (Ar (reals V) fun p : ℕ × ℕ ↦ L p.1 = p.2) ∧ m₀ ≤ L 0 ∧
      (∀ p, ZFSet.pair (zfNat (L 0)) p ∈ r → S 0 ⊆ p) ∧
      ∀ z, z ∈ F 0 ↔ z = ZFSet.pair (zfNat (L 0)) G₀ := by
  -- The enumerations.
  obtain ⟨s₀, hs₀, ℓ₀, S₀, F₀, hf₀, hq₀, h₀⟩ := h.exists_start_seq hr hrs hru hG₀ hG₀t
  obtain ⟨f, hf, ℓ, S, F, hs, hpart, hall⟩ := h.exists_all_seqs hs₀ hf₀ fun L ↦ ⟨_, hq₀.mem L⟩
  obtain ⟨𝒜, h𝒜, β, hβ, b, hbA, hbβ, hbN, hbΩ, hbf, hbδ⟩ := h.exists_finsets
  obtain ⟨τ, hτ, G, hGτ, hG, hGs⟩ := h.exists_table_enum hG₀ hG₀t
  obtain ⟨θ', N', h', hfN, hxs, γ, hγA, hγ⟩ := h.exists_threshold hs hf hpart (xs := [𝒜, β, τ])
    (by simp [h𝒜, hβ, hτ])
  have h𝒱 : ArithClosed (reals V) := arithClosed_reals
  have hsub : reals N' ⊆ reals V := fun _ hS ↦ h'.model.model.trans hS
  have hlV : Ar (reals V) fun p : ℕ × ℕ ↦ l p.1 = p.2 := hsub h'.ar
  have hc : Primrec fun i : ℕ ↦ i.unpair.1.unpair.2 :=
    Primrec.snd.comp (Primrec.unpair.comp (Primrec.fst.comp Primrec.unpair))
  have hRS := (h'.readsSeq hs hfN hc).mono hsub
  have hGH (n : ℕ) : G n ∈ H := by
    obtain ⟨e, he⟩ := (hG n).2
    exact h.table_mem he (h.model.model.trans (hG n).1)
  -- The relation between the indices of subsequent stages.
  let cs (v : ℕ) : ℕ := v.unpair.1.unpair.2
  let P (v : ℕ) : Prop := Decides l (fun t ↦ node t ∈ S v) (codesAt (S v) (F v))
    (readWidth (cs v) (cs v)) ∧ Light l (cs v) x (S v) (F v) v.unpair.2
  let R (n v v' : ℕ) : Prop := (PointKept.env D V T Y H).Entry (S v) (F v) (b n) (zfNat (n + 1))
    (G n) (zfNat v'.unpair.2) (zfNat (ℓ v')) (S v') (F v') ∧ P v' ∧ v.unpair.2 < v'.unpair.2 ∧
      ℓ v < v'.unpair.2 ∧ n ≤ v'.unpair.1 ∧ γ v'.unpair.1 ≤ v'.unpair.2
  have hPA : Ar (reals V) P := by
    refine Ar.and h𝒱 (hsub (ar_decides h'.model.arithClosed h'.ar
      (hs.ar_tree h'.model hfN h'.env.C h'.env.H)
      (hs.ar_codes h'.model hfN h'.env.C h'.env.H h'.env.H) hc)) ?_
    exact (hRS.ar_light h𝒱 hxV hlV).comp h𝒱 (f := fun v : ℕ ↦ (v, v.unpair.2))
      (by arith h𝒱 [Primrec.unpair])
  have hRA : Ar (reals V) fun p : (ℕ × ℕ) × ℕ ↦ R p.1.1 p.1.2 p.2 := by
    obtain ⟨E, hE, hEe⟩ : ∃ E : (ℕ × ℕ) × ℕ → Prop, Ar (reals V) E ∧ ∀ n v v',
      (PointKept.env D V T Y H).Entry (S v) (F v) (b n) (zfNat (n + 1)) (G n)
        (zfNat v'.unpair.2) (zfNat (ℓ v')) (S v') (F v') ↔ E ((n, v), v') :=
      ⟨_, hsub (h'.ar_entry hs hfN (hxs 𝒜 (by simp)) (hxs β (by simp)) (hxs τ (by simp)) hbA hbβ
        hGH hGτ), fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨g, hg, hgγ⟩ : ∃ g : ℕ × ℕ → Prop, Ar (reals V) g ∧ ∀ k v, γ k = v ↔ g (k, v) :=
      ⟨_, hsub hγA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨m, hm, hmℓ⟩ : ∃ m : ℕ × ℕ → Prop, Ar (reals V) m ∧ ∀ k v, ℓ k = v ↔ m (k, v) :=
      ⟨_, hsub (hs.ar_level h'.model hfN h'.env.C h'.env.H), fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals V) fun p : (ℕ × ℕ) × ℕ ↦ E ((p.1.1, p.1.2), p.2) ∧ P p.2 ∧
        p.1.2.unpair.2 < p.2.unpair.2 ∧ (∃ a, m (p.1.2, a) ∧ a < p.2.unpair.2) ∧
          p.1.1 ≤ p.2.unpair.1 ∧ ∃ a, g (p.2.unpair.1, a) ∧ a ≤ p.2.unpair.2 := by
      arith h𝒱 [hE, hPA, hm, hg, Primrec.unpair]
    refine this.of_iff fun p ↦ ?_
    simp only [R, hEe, ← hmℓ, ← hgγ, exists_eq_left']
  let Q (v : ℕ) : Prop := P v ∧ S v ∈ N ∧ F v ∈ N ∧
    ∃ e, Readable l e (D.poset h.sub h.T_mem h.Y_mem) (S v) (F v)
  have hmemN (v : ℕ) : S v ∈ N ∧ F v ∈ N := by
    obtain ⟨s, hsN, ℓ', S', F', h1, h2⟩ := hpart v.unpair.1
    have h3 := h2 v.unpair.2
    rw [Nat.pair_unpair] at h3
    rw [h3.2.1, h3.2.2]
    exact h1.mem_submodel h.model hsN h.env.C h.env.H _
  have hgood {n v v' : ℕ} (hR : R n v v') : Good D T Y (S v) (F v) (b n) (n + 1) (G n)
      v'.unpair.2 (ℓ v') (S v') (F v') :=
    (entry_iff_good h.sub h.valid (hs.cond v) (hs.cond v') (hbΩ n) (hs.sub v) h.nats_mem).mp hR.1
  have hQR (n v v' : ℕ) (hv : Q v) (hR : R n v v') : Q v' := by
    obtain ⟨-, -, -, e, he⟩ := hv
    obtain ⟨e', he'⟩ := (hG n).2
    exact ⟨hR.2.1, (hmemN v').1, (hmemN v').2, max e e', (hgood hR).readable
      (he.mono_exp (le_max_left _ _)) h.valid (he'.mono (le_max_right _ _)) (hs.cond v')⟩
  -- Good indices for a sequence of readable conditions.
  have hfind {s : ZFSet.{u}} {ℓ' : ℕ → ℕ} {S' F' : ℕ → ZFSet.{u}} (hsN : s ∈ N)
      (hsf : (PointKept.env D V T Y H).Fun s) (hsq : IsSeq (D.conds V T Y) H H s ℓ' S' F')
      {e m : ℕ} (he : ∀ L, Readable l e (D.poset h.sub h.T_mem h.Y_mem) (S' L) (F' L))
      (hm : ∀ L, {z | z ∈ F' L}.encard ≤ m) (n a : ℕ) : ∃ v, P v ∧ a ≤ v.unpair.2 ∧
        n ≤ v.unpair.1 ∧ γ v.unpair.1 ≤ v.unpair.2 ∧ ℓ v = ℓ' v.unpair.2 ∧ S v = S' v.unpair.2 ∧
          F v = F' v.unpair.2 := by
    obtain ⟨k, hk, hkc, hkp⟩ := hall s hsN hsf ℓ' S' F' hsq n (max e m)
    obtain ⟨L, hL, hLa⟩ := ((h.eventually_light hsq hsN (max e m) hx).and
      (eventually_ge_atTop (max a (γ k)))).exists
    refine ⟨Nat.pair k L, ?_⟩
    simp only [P, cs, Nat.unpair_pair, hkc]
    rw [(hkp L).1, (hkp L).2.1, (hkp L).2.2]
    exact ⟨⟨(he L).exists_decides h.valid h.labels (hm L), hL⟩, (le_max_left _ _).trans hLa, hk,
      (le_max_right _ _).trans hLa, rfl, rfl, rfl⟩
  obtain ⟨i₀, hi₀P, hi₀, -, -, -, hi₀S, hi₀F⟩ := hfind hs₀ hf₀ hq₀ (e := e₀) (m := 1)
    (fun L ↦ (h₀ L).2.2) (fun L ↦ by
      have : {z | z ∈ F₀ L} = {ZFSet.pair (zfNat L) G₀} := Set.ext fun z ↦ (h₀ L).2.1 z
      simp [this]) 0 m₀
  have hQ₀ : Q i₀ := ⟨hi₀P, (hmemN _).1, (hmemN _).2, e₀, by
    rw [hi₀S, hi₀F]; exact (h₀ _).2.2⟩
  obtain ⟨I, hI0, hIR, hIQ, hIA⟩ := exists_seq_of_step h𝒱 hRA hQ₀ (fun n v hv ↦ by
    obtain ⟨-, hSN, hFN, e, he⟩ := id hv
    obtain ⟨e', he'⟩ := (hG n).2
    have he1 := he.mono_exp (le_max_left e e')
    have he2 := he'.mono (le_max_right e e')
    obtain ⟨s, hsN, ℓ', S', F', hsf, hsq, hg⟩ := h.exists_good_seq hSN hFN (hs.fin v) (hbN n)
      (hG n).1 he1 he2 (hbΩ n) (hbf n) (n + 1)
    obtain ⟨v', h1, h2, h3, h4, h5, h6, h7⟩ := hfind hsN hsf hsq (e := max e e')
      (m := he.finite.toFinset.card + 1)
      (fun L ↦ (hg L).readable he1 h.valid he2 (hsq.cond L)) (fun L ↦ by
        have h8 : {z | z ∈ F' L} = insert (ZFSet.pair (zfNat L) (G n)) {z | z ∈ F v} :=
          Set.ext fun z ↦ ((hg L).mem z).trans or_comm
        rw [h8, Nat.cast_add, Nat.cast_one, ← Set.encard_coe_eq_coe_finsetCard,
          he.finite.coe_toFinset]
        exact Set.encard_insert_le _ _) n (max v.unpair.2 (ℓ v) + 1)
    have hR : R n v v' := by
      refine ⟨(entry_iff_good h.sub h.valid (hs.cond v) (hs.cond v') (hbΩ n) (hs.sub v)
        h.nats_mem).mpr ?_, h1, by omega, by omega, h3, h4⟩
      rw [h5, h6, h7]
      exact hg _
    exact ⟨v', hR, hQR n v v' hv hR⟩) hQR
  refine ⟨fun n ↦ S (I n), fun n ↦ F (I n), b, G, fun n ↦ (I n).unpair.2, fun n ↦ ℓ (I n),
    fun n ↦ cs (I n), ⟨fun n ↦ (hIQ n).2.1, fun n ↦ (hIQ n).2.2.2, fun n ↦ (hIQ n).1.1,
    fun n ↦ hgood (hIR n),
    fun n ↦ (hIR n).2.2.1, fun n ↦ (hIR n).2.2.2.1, fun n ↦ (hIQ n).1.2, fun α hα hαN ↦ ?_,
    fun α hα hαN ↦ hbδ α hα hαN, hGs⟩, hRS.part h𝒱 hIA, ?_,
    hi₀.trans_eq (by simp only [hI0]), ?_, ?_⟩
  · obtain ⟨k₀, hk₀⟩ := eventually_atTop.mp (hγ α hα hαN)
    refine eventually_atTop.mpr ⟨k₀ + 1, fun n hn j hj ↦ ?_⟩
    obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have h1 := hk₀ (I (n + 1)).unpair.1 ((by omega : k₀ ≤ n).trans (hIR n).2.2.2.2.1) j
      ((hIR n).2.2.2.2.2.trans hj) _ hj
    rwa [Nat.pair_unpair] at h1
  · have : Ar (reals V) fun p : ℕ × ℕ ↦ ∃ i, I p.1 = i ∧ i.unpair.2 = p.2 := by
      obtain ⟨J, hJ, hJI⟩ : ∃ J : ℕ × ℕ → Prop, Ar (reals V) J ∧ ∀ n i, I n = i ↔ J (n, i) :=
        ⟨_, hIA, fun _ _ ↦ Iff.rfl⟩
      simp only [hJI]
      arith h𝒱 [hJ, Primrec.unpair]
    exact this.of_iff fun p ↦ by simp only [exists_eq_left']
  · simp only [hI0]
    rw [hi₀S]
    exact (h₀ _).1
  · simp only [hI0]
    rw [hi₀F]
    exact (h₀ _).2.1

end Setting

end TopologyByExample.Forcing.PointKept
