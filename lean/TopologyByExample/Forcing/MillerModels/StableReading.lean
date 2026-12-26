/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Real
public import TopologyByExample.Forcing.FilterMiller.PPoint
import TopologyByExample.Forcing.FilterMiller.Reaping
import TopologyByExample.Forcing.PPoint.LimitGenerate
import all TopologyByExample.Forcing.FilterMiller.Reaping
import all TopologyByExample.Forcing.PPoint.LimitGenerate

/-!
# Stable reading of names for the forcing with big families

Let `m` be the generic set of the forcing with big families over `V`, and let `x` be a set of
natural numbers in the extension. Then there are sets `u s`, for the finite sets `s`, and
numbers `k a l`, definable over `V`, such that `x` and `u (m ∩ a)` agree below `l` whenever `m` has
no element in the interval from `a` to `k a l`.

The proof first finds conditions with a stem above which every bit is decided in the same way by
all nodes which leave the stem late, and then a condition all of whose nodes have this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → Prop} {p q r d : Pre}
  {o s t : Finset ℕ} {i : ℕ}

/-- Every number is settled for one of the properties far above the node `s`. -/
def StableAt (A B : ℕ → Pre → Prop) (q : Pre) (s : Finset ℕ) : Prop :=
  ∀ i, i ∈ Late A q s ∨ i ∈ Late B q s

/-- Settled numbers remain settled in extensions. -/
theorem Late.mono (hA : Forced V A) (h : i ∈ Late A p s) (hqp : Below' q p) : i ∈ Late A q s := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, fun t ht h1 h2 h3 ↦ hA.mono (hk t (hqp.sub ht) h1 h2 h3) (above_mono hqp t)⟩

/-- Numbers settled in the part above a node are settled. -/
theorem Late.of_above (hA : Forced V A) (h : i ∈ Late A (above s q) s) : i ∈ Late A q s := by
  obtain ⟨k, hk⟩ := h
  refine ⟨k, fun t ht h1 h2 h3 ↦ hA.mono (hk t ⟨ht, h1⟩ h1 h2 h3) ⟨.of_subset fun z hz ↦ ?_,
    fun x hx ↦ ?_⟩⟩
  · exact ⟨⟨hz.1, hz.2.anti h1.1⟩, hz.2⟩
  · exact ⟨⟨hx.1, h1.trans hx.2⟩, hx.2⟩

theorem StableAt.mono (hA : Forced V A) (hB : Forced V B) (h : StableAt A B p s)
    (hqp : Below' q p) : StableAt A B q s :=
  fun i ↦ (h i).imp (Late.mono hA · hqp) (Late.mono hB · hqp)

theorem StableAt.of_above (hA : Forced V A) (hB : Forced V B) (h : StableAt A B (above s q) s) :
    StableAt A B q s :=
  fun i ↦ (h i).imp (Late.of_above hA) (Late.of_above hB)

private theorem late_def (hA : Forced V A) :
    DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late A (dp (ρ 2)) (de (Finset ℕ) (ρ 1))) := by
  have h1 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 2)) (above (de (Finset ℕ) (ρ 0)) (dp (ρ 4)))) :=
    hA.defn.app_pre (.ofDef (.var 2)) (.above (.ofDef (.var 0)) (.dp (.var 4)))
  have : DefinablePred V (fun ρ ↦ ∃ k, ∀ t ∈ (dp (ρ 2)).S, Ext (de (Finset ℕ) (ρ 1)) t →
    t ≠ de (Finset ℕ) (ρ 1) → (∀ a ∈ t, a ∉ de (Finset ℕ) (ρ 1) → k ≤ a) →
      A (de ℕ (ρ 0)) (above t (dp (ρ 2)))) := by
    pdef [h1]
  exact this

/-- Every condition has an extension with the same stem which is stable at the stem. -/
theorem exists_stableAt (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ StableAt A B q o := by
  have h𝒳 : DefP V (fun p ↦ Cond p o) := by unfold DefP; pdef
  have hR : DefinablePred V (fun ρ ↦ Below' (dp (ρ 2)) (dp (ρ 1)) ∧
      (A (de ℕ (ρ 0)) (dp (ρ 2)) ∨ B (de ℕ (ρ 0)) (dp (ρ 2)))) := by
    have h1 := hA.defn.app (.ofDef (.var 0)) 2
    have h2 := hB.defn.app (.ofDef (.var 0)) 2
    pdef [h1, h2]
  obtain ⟨P, h0, hP, hstep, hPt⟩ := exists_seq h𝒳 (R := fun i p q ↦ Below' q p ∧ (A i q ∨ B i q))
    hR hp hpo fun i p hp hpo ↦ by
      obtain ⟨q, h1, h2, h3, h4⟩ := exists_pure hA hB hAB i hp hpo
      exact ⟨q, h1, h2, h3, h4⟩
  obtain ⟨q, hq, hqo, hqP, hd⟩ := exists_diagonal hPt (fun n ↦ (hP n).2) fun n ↦ (hstep n).1
  refine ⟨q, hq, hqo, h0 ▸ hqP, fun i ↦ ?_⟩
  obtain ⟨k, hk⟩ := hd (i + 1)
  exact (hstep i).2.imp (fun h ↦ ⟨k, fun t ht _ h1 h2 ↦ hA.mono h (hk t ht h1 h2)⟩)
    fun h ↦ ⟨k, fun t ht _ h1 h2 ↦ hB.mono h (hk t ht h1 h2)⟩

/-- Every condition has an extension with the same stem which is stable at all nodes. -/
theorem exists_stable (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ ∀ s ∈ q.S, StableAt A B q s := by
  obtain ⟨p', hp', hpo', hle, hs⟩ := exists_stableAt hA hB hAB hp hpo
  let D (_ : ℕ) (d : Pre) : Prop := ∃ t, Cond d t ∧ StableAt A B d t
  have hD : DefNP V D := by
    have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late A (dp (ρ 3)) (de (Finset ℕ) (ρ 1))) :=
      ((late_def hA).reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late B (dp (ρ 3)) (de (Finset ℕ) (ρ 1))) :=
      ((late_def hB).reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    unfold DefNP D StableAt
    pdef [h1, h2]
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_skeleton (𝒳 := fun _ ↦ True) (.prop' _) hD hD
    (fun _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ h ↦ h)
    (fun _ d t _ hd hdt ↦ by
      obtain ⟨t', ht', h⟩ := hd
      obtain rfl := hdt.stem_unique ht'
      exact ⟨t, hdt.above hdt.stem, h.mono hA hB (above_le t d)⟩)
    hp' trivial hpo' fun q s _ hq hqs _ ↦ by
      obtain ⟨d, hd, hds, hdq, h⟩ := exists_stableAt hA hB hAB hq hqs
      exact ⟨d, s, hd, ⟨s, hds, h⟩, hds, hdq⟩
  refine ⟨q, hq, hqo, hqp.trans hle, fun s hsS ↦ ?_⟩
  by_cases hso : s = o
  · exact hso ▸ hs.mono hA hB hqp
  · obtain ⟨d, -, ⟨t, ht, hdt⟩, hds, hsd⟩ := h s hsS hso
    obtain rfl := hds.stem_unique ht
    exact (hdt.mono hA hB hsd).of_above hA hB

/-- The numbers below `l` are decided, by the sets of numbers settled above `t ∩ a`, by all nodes
`t` without elements between `a` and `k`. -/
def Reads (A B : ℕ → Pre → Prop) (p : Pre) (a l k : ℕ) : Prop :=
  ∀ t ∈ p.S, (∃ i ∈ t, a ≤ i) → (∀ i ∈ t, a ≤ i → k ≤ i) → ∀ s : Finset ℕ,
    (∀ i, i ∈ s ↔ i ∈ t ∧ i < a) → ∀ i < l,
      (i ∈ Late A p s → A i (above t p)) ∧ (i ∉ Late A p s → B i (above t p))

theorem reads_def (hA : Forced V A) (hB : Forced V B) : DefinablePred V (fun ρ ↦
    Reads A B (dp (ρ 3)) (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2))) := by
  have h1 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 0)) (above (de (Finset ℕ) (ρ 2)) (dp (ρ 6)))) :=
    hA.defn.app_pre (.ofDef (.var 0)) (.above (.ofDef (.var 2)) (.dp (.var 6)))
  have h2 : DefinablePred V (fun ρ ↦ B (de ℕ (ρ 0)) (above (de (Finset ℕ) (ρ 2)) (dp (ρ 6)))) :=
    hB.defn.app_pre (.ofDef (.var 0)) (.above (.ofDef (.var 2)) (.dp (.var 6)))
  have h3 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late A (dp (ρ 6)) (de (Finset ℕ) (ρ 1))) :=
    ((late_def hA).reindex (fun | 0 => 0 | 1 => 1 | _ => 6)).of_iff fun _ _ ↦ Iff.rfl
  unfold Reads
  pdef [h1, h2, h3]

/-- Every condition has an extension with the same stem which reads all numbers. -/
theorem exists_reads (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ ∀ a l, ∃ k, Reads A B q a l k := by
  classical
  obtain ⟨q, hq, hqo, hqp, hs⟩ := exists_stable hA hB hAB hp hpo
  obtain ⟨b, hb⟩ := exists_bound o
  have hqZ := hq.Z
  have hqS := hq.S
  obtain ⟨n, hn0, hn, hnt⟩ := exists_natSeq (V := V)
    (R := fun i u v ↦ u < v ∧ Window q.Z i u v) (by
      pdef [STerm.window]) b fun i u ↦ by
    obtain ⟨v, hv⟩ := hqo.big.exists_window i u
    exact ⟨max v (u + 1), by omega, hv _ (le_max_left _ _)⟩
  have hnm : StrictMono n := strictMono_nat_of_lt_succ fun i ↦ (hn i).1
  let S' : Set (Finset ℕ) := {s | s ∈ q.S ∧ ∀ i : ℕ, ∀ t : Finset ℕ,
    (∀ a, a ∈ t ↔ a ∈ s ∧ a < n i) → t ∈ q.S}
  let r : Pre := ⟨{z | z ∈ q.Z ∧ ∃ i : ℕ, ∀ a ∈ z, n i ≤ a ∧ a < n (i + 1)}, S'⟩
  have hS' {s : Finset ℕ} (h : s ∈ S') (i : ℕ) : s.filter (· < n i) ∈ S' := by
    refine ⟨h.2 i _ fun a ↦ Finset.mem_filter, fun j t ht ↦ h.2 (min i j) t fun a ↦ ?_⟩
    rw [ht, Finset.mem_filter, hnm.monotone.map_min, lt_min_iff, and_assoc]
  have hro : Cond r o := by
    refine ⟨big_of_windows fun k m ↦ ?_, ⟨hqo.stem, fun i t ht ↦ ?_⟩, fun s hs ↦ hqo.ext s hs.1,
      fun s hs z hz hsz ↦ ?_⟩
    · exact ⟨_, max k m, _, _, le_max_left _ _, (le_max_right k m).trans hnm.le_apply,
        (hn _).2, fun z hz h ↦ ⟨hz, _, h⟩⟩
    · have : t = o := Finset.ext fun a ↦ (ht a).trans
        ⟨And.left, fun h ↦ ⟨h, (hb a h).trans_le (hn0 ▸ hnm.monotone (Nat.zero_le i))⟩⟩
      exact this ▸ hqo.stem
    · obtain ⟨hzZ, j, hzj⟩ := hz
      obtain ⟨x, hx, h0, hS⟩ := hqo.step s hs.1 z hzZ hsz
      refine ⟨x, hx, h0, hS, fun i t ht ↦ ?_⟩
      rcases le_or_gt i j with hij | hij
      · refine hs.2 i t fun a ↦ (ht a).trans ?_
        rw [Finset.mem_union]
        refine and_congr_left fun ha ↦ or_iff_left fun hax ↦ ?_
        have := (hzj a (hx hax)).1
        have := hnm.monotone hij
        omega
      · have hji := hnm.monotone (Nat.succ_le_of_lt hij)
        obtain ⟨c, hc⟩ := h0
        have : t = s ∪ x := Finset.ext fun a ↦ (ht a).trans ⟨And.left, fun h ↦ ⟨h, ?_⟩⟩
        · exact this ▸ hS
        · rcases Finset.mem_union.mp h with h | h
          · exact ((hsz a h c (hx hc)).trans (hzj c (hx hc)).2).trans_le hji
          · exact (hzj a (hx h)).2.trans_le hji
  have hrq : Below' r q := ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩
  have hr : RealP V r := by
    refine PTerm.real (P := fun _ ↦ r) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    pdef [Term.at hnt]
  refine ⟨r, hr, hro, hrq.trans hqp, fun a l ↦ ?_⟩
  -- a bound for all nodes below the end of the window containing `a`
  have hk (s : Finset ℕ) (i : ℕ) : ∃ k, s ∈ r.S → ∀ t ∈ r.S, Ext s t → t ≠ s →
      (∀ a ∈ t, a ∉ s → k ≤ a) →
        (i ∈ Late A r s → A i (above t r)) ∧ (i ∉ Late A r s → B i (above t r)) := by
    by_cases hsr : s ∈ r.S
    · by_cases h : i ∈ Late A r s
      · exact ⟨h.choose, fun _ t ht h1 h2 h3 ↦
          ⟨fun _ ↦ h.choose_spec t ht h1 h2 h3, fun h' ↦ (h' h).elim⟩⟩
      · have h' : i ∈ Late B r s :=
          ((hs s hsr.1).mono hA hB hrq i).resolve_left h
        exact ⟨h'.choose, fun _ t ht h1 h2 h3 ↦
          ⟨fun h' ↦ (h h').elim, fun _ ↦ h'.choose_spec t ht h1 h2 h3⟩⟩
    · exact ⟨0, fun h ↦ (hsr h).elim⟩
  choose K hK using hk
  let e := n a
  have hae : a ≤ e := hnm.le_apply
  refine ⟨max e ((Finset.range e).powerset.sup fun s ↦ (Finset.range l).sup (K s)),
    fun t ht ⟨c, hct, hac⟩ hgap s hst i hi ↦ ?_⟩
  have hse : s = t.filter (· < e) := Finset.ext fun b ↦ by
    rw [hst, Finset.mem_filter]
    refine and_congr_right fun hbt ↦ ⟨fun h ↦ h.trans_le hae, fun h ↦ ?_⟩
    by_contra hab
    have := (le_max_left _ _).trans (hgap b hbt (not_lt.mp hab))
    omega
  have hsS : s ∈ r.S := hse ▸ hS' ht a
  have hsr : s ∈ (Finset.range e).powerset := Finset.mem_powerset.mpr fun b hb ↦
    Finset.mem_range.mpr (((hst b).mp hb).2.trans_le hae)
  refine hK s i hsS t ht ⟨fun b hb ↦ ((hst b).mp hb).1, fun b hb hbs c hc ↦ ?_⟩ ?_ fun b hb hbs ↦ ?_
  · have h1 := ((hst c).mp hc).2
    have h2 : ¬ b < a := fun h ↦ hbs ((hst b).mpr ⟨hb, h⟩)
    omega
  · rintro rfl
    exact absurd ((hst c).mp hct).2 (not_lt.mpr hac)
  · have h2 : a ≤ b := not_lt.mp fun h ↦ hbs ((hst b).mpr ⟨hb, h⟩)
    calc K s i ≤ (Finset.range l).sup (K s) := Finset.le_sup (Finset.mem_range.mpr hi)
      _ ≤ (Finset.range e).powerset.sup fun s ↦ (Finset.range l).sup (K s) :=
        Finset.le_sup (f := fun s ↦ (Finset.range l).sup (K s)) hsr
      _ ≤ b := (le_max_right _ _).trans (hgap b hb h2)

/-- **Stable reading.** Every set `x` of natural numbers in the extension agrees below `l` with a
set `u s` of the ground model, if `s` is the part of the generic set below `a` and this set has no
element between `a` and `k a l`. -/
theorem exists_reading {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric (fmPoset M.carrier) G) {x : ZFSet.{u}} (hx : x ∈ (M.extend _ hG).carrier) :
    ∃ (u : Finset ℕ → Set ℕ) (k : ℕ → ℕ → ℕ),
      DefinablePred M.carrier (fun ρ ↦ de ℕ (ρ 0) ∈ u (de (Finset ℕ) (ρ 1))) ∧
      Term M.carrier (fun ρ ↦ k (de ℕ (ρ 0)) (de ℕ (ρ 1))) ∧
      ∀ a l, (∀ i ∈ realSet G, a ≤ i → k a l ≤ i) → ∀ s : Finset ℕ,
        (∀ i, i ∈ s ↔ i ∈ realSet G ∧ i < a) → ∀ i < l, (zfNat i ∈ x ↔ i ∈ u s) := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hx
  obtain ⟨D, E, h, he⟩ := decisions_of_name (fmPoset M.carrier) hτ
  have hA := forced_dense h.yes.mem
  have hB := forced_dense h.no.mem
  have ht : Total M.carrier (Dense M.carrier D) (Dense M.carrier E) := fun i p o hp hpo ↦ by
    obtain ⟨y, hy, h'⟩ := h.dense (cd_mem_P hp hpo) (zfNat_mem_omega i)
    obtain ⟨d, t, -, hd, -, hdt, -, rfl, hdp⟩ := le_cd_iff.mp hy
    exact ⟨d, t, hd, hdt, hdp, h'.imp (.of_table h.yes hd hdt) (.of_table h.no hd hdt)⟩
  have hrd := reads_def hA hB
  let A := Dense M.carrier D
  let B := Dense M.carrier E
  obtain ⟨y, hy, hall, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun y ↦ ∀ a l, ∃ k, Reads A B (dp y) a l k) (by
      have h1 : DefinablePred M.carrier (fun ρ ↦
          Reads A B (dp (ρ 3)) (de ℕ (ρ 2)) (de ℕ (ρ 1)) (de ℕ (ρ 0))) :=
        (hrd.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
      have h2 : DefinablePred M.carrier (fun ρ ↦ ∀ a l, ∃ k, Reads A B (dp (ρ 0)) a l k) := by
        pdef [h1]
      exact h2) fun y hy _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hy
      obtain ⟨q, hq, hqo, hqp, h⟩ := exists_reads hA hB ht hp hpo
      exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo hqp, by rwa [dp_cd]⟩
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp (hG.subset hy)
  rw [dp_cd] at hall
  have hbit (i : ℕ) : zfNat i ∈ val G τ ↔ ∃ w ∈ G, ZFSet.pair w (zfNat i) ∈ D := by
    have hiw := zfNat_mem_omega.{u} i
    have h := truth_mem hG (check_mem (ForcingPoset.one_mem _) (trans omega_mem hiw)) hτ
      (isName_check (ForcingPoset.one_mem_P _) _) hn
    rw [val_check hG.one_mem] at h
    exact h.trans (exists_congr fun w ↦ and_congr_right fun _ ↦ by rw [he, and_iff_right hiw])
  have hmeet {D : ZFSet.{u}} (hD : Table (fmPoset M.carrier) D) {i : ℕ} {r : Pre} {c : Finset ℕ}
      (hr : RealP M.carrier r) (hrc : Cond r c) (hrG : cd r ∈ G) (h : Dense M.carrier D i r) :
      ∃ w ∈ G, ZFSet.pair w (zfNat i) ∈ D := by
    have hDm := hD.mem
    have hiV : zfNat.{u} i ∈ M.carrier := trans omega_mem (zfNat_mem_omega i)
    obtain ⟨w, hw, h, -⟩ := hG.meets_definable_denseBelow hrG
      (Q := fun w ↦ ZFSet.pair w (zfNat i) ∈ D) (by zfdef) fun v hv hvr ↦ by
        obtain ⟨r', c', -, hr', -, hrc', -, rfl, hle⟩ := le_cd_iff.mp hvr
        obtain ⟨d, t, hd, hdt, hdr, h⟩ := h r' c' hr' hrc' hle
        exact ⟨_, cd_mem_P hd hdt, cd_le hd hr' hdt hrc' hdr, h⟩
    exact ⟨w, hw, h⟩
  have hu : DefinablePred M.carrier (fun ρ ↦ de ℕ (ρ 0) ∈ Late A p (de (Finset ℕ) (ρ 1))) :=
    hA.late hp
  refine ⟨Late A p, fun a l ↦ sInf {k | Reads A B p a l k}, hu, ?_, fun a l hgap s hs i hi ↦ ?_⟩
  · have h0 : DefinablePred M.carrier (fun ρ ↦
        Reads A B p (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2))) := by
      have hpM := hp.cd
      have h1 : DefinablePred M.carrier (fun ρ ↦ ∃ y ∈ M.carrier, y = cd p ∧
          Reads A B (dp y) (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2))) := by
        have h2 : DefinablePred M.carrier (fun ρ ↦
            Reads A B (dp (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2)) (de ℕ (ρ 3))) :=
          (hrd.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
        zfdef [h2]
      exact h1.of_iff fun ρ _ ↦ ⟨by rintro ⟨_, -, rfl, h⟩; rwa [dp_cd] at h,
        fun h ↦ ⟨_, hpM, rfl, by rwa [dp_cd]⟩⟩
    have h1 : DefinablePred M.carrier (fun ρ ↦
        Reads A B p (de ℕ (ρ 1)) (de ℕ (ρ 2)) (de ℕ (ρ 0))) :=
      (h0.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred M.carrier (fun ρ ↦
        Reads A B p (de ℕ (ρ 2)) (de ℕ (ρ 3)) (de ℕ (ρ 0))) :=
      (h0.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have h3 : DefinablePred M.carrier (fun ρ ↦ Reads A B p (de ℕ (ρ 1)) (de ℕ (ρ 2)) (de ℕ (ρ 0)) ∧
        ∀ y, Reads A B p (de ℕ (ρ 1)) (de ℕ (ρ 2)) y → de ℕ (ρ 0) ≤ y) := by rdef [h1, h2]
    have hm (a l : ℕ) : Reads A B p a l (sInf {k | Reads A B p a l k}) :=
      Nat.sInf_mem (s := {k | Reads A B p a l k}) (hall a l)
    refine h3.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ?_, fun he ↦ ?_⟩
    · exact le_antisymm (h2 _ (hm _ _)) (Nat.sInf_le h1)
    · change de ℕ (ρ 0) = sInf _ at he
      rw [he]
      exact ⟨hm _ _, fun y hy ↦ Nat.sInf_le hy⟩
  · obtain ⟨b, ⟨q, c, hq, hqc, hbc⟩, hab⟩ := realSet_infinite hG a
    obtain ⟨w, hw, h1, h2⟩ := hG.directed hy hq
    obtain ⟨r, t, -, hr, -, hrt, -, rfl, hrp⟩ := le_cd_iff.mp h1
    obtain ⟨r', t', -, hr', -, hrt', -, he', hrq⟩ := le_cd_iff.mp h2
    obtain rfl := cd_injective he'
    have hbt : b ∈ t := (hqc.ext t (hrq.sub hrt.stem)).1 hbc
    have htm : ∀ j ∈ t, j ∈ realSet G := fun j hj ↦ ⟨r, t, hw, hrt, hj⟩
    have htt : ∀ j ∈ realSet G, j < a → j ∈ t := fun j hj hja ↦ by
      obtain ⟨s', hs', hjs⟩ := realSet_sub hG hw hj
      by_contra hjt
      have := (hrt.ext s' hs').2 j hjs hjt b hbt
      omega
    have hread := Nat.sInf_mem (s := {k | Reads A B p a l k}) (hall a l) t (hrp.sub hrt.stem)
      ⟨b, hbt, hab⟩
      (fun j hj ↦ hgap j (htm j hj)) s (fun j ↦ (hs j).trans
        ⟨fun h ↦ ⟨htt j h.1 h.2, h.2⟩, fun h ↦ ⟨htm j h.1, h.2⟩⟩) i hi
    have hdown {A : ℕ → Pre → Prop} (hA : Forced M.carrier A) (h : A i (above t p)) : A i r :=
      hA.dense fun r' u hr' hu hle ↦ ⟨above u r', u, hr'.above u, hu.above hu.stem, above_le u r',
        hA.mono h ((above_mono (hle.trans hrp) u).trans (above_anti (hrt.ext u
          (hle.sub hu.stem)) p))⟩
    have hrG : cd r ∈ G := hw
    rw [hbit]
    constructor
    · rintro ⟨w, hw, hwD⟩
      by_contra hi'
      obtain ⟨v, hv, hvE⟩ := hmeet h.no hr hrt hrG (hdown hB (hread.2 hi'))
      obtain ⟨_, _, hws, hwt⟩ := hG.directed hw hv
      exact h.disjoint (h.yes.mono hws hwD) (h.no.mono hwt hvE)
    · exact fun hi' ↦ hmeet h.yes hr hrt hrG (hdown hA (hread.1 hi'))

end TopologyByExample.Forcing.FilterMiller
