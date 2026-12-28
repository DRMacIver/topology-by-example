/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceRows
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Splitting every infinite set of natural rows

In the argument after A. Dow's *Compact C-closed spaces need not be sequential*,
the first split at the cut can be made to disagree with a row beyond any
alleged threshold. All the earlier tests on this row miss in the changed filter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split

variable (W : Run.{u}) {a b j p r Y E : ZFSet.{u}} {k : ℕ}

/-- A deciding list for a natural number gives its actual bit. -/
theorem row_read (ha : a ∈ W.κ) (hp : p ∈ W.G) (hj : j ∈ W.O)
    (hm : W.L a j ∈ dom p) {c : Bool}
    (hc : read (natural k (· ∈ W.miss (W.r a) (ZFSet.pair W.O (zfNat k))))
      (W.list p (W.L a j) j) = some c) :
    c = W.value (W.r a) (ZFSet.pair W.O (zfNat k)) j := by
  apply W.decides (W.branch ha) (.inr ⟨k, rfl⟩) hj (.inr (not_ord_pair _ _))
    (W.first (W.branch ha) j) (W.occurs_at hp hm)
  exact Eq.trans (read_congr fun _ hx ↦
    matches_row isOrdinal_aleph1In hj k (legal W.decoder hj hx)) hc

private theorem bound_list (s : Stem ZFSet.{u}) :
    ∃ n : ℕ, ∀ k x, (Sum.inl k, x) ∈ s → k ≤ n := by
  induction s with
  | nil => exact ⟨0, by simp⟩
  | cons a s ih =>
    obtain ⟨n, hn⟩ := ih
    rcases a with ⟨l | _, y⟩
    · refine ⟨max n l, fun k x hx ↦ ?_⟩
      rcases List.mem_cons.mp hx with he | he
      · obtain rfl := Sum.inl.inj (Prod.mk.inj he).1
        exact le_max_right _ _
      · exact le_max_of_le_left (hn k x he)
    · refine ⟨n, fun k x hx ↦ hn k x ?_⟩
      exact (List.mem_cons.mp hx).resolve_left (by simp)

private theorem together (ht : ∀ j ∈ W.O, ∃ m ∈ ZFSet.omega, W.Tail a b m j)
    (hf : E.toSet.Finite) (hs : E ⊆ W.O) :
    ∃ n : ℕ, ∀ j ∈ E, W.Tail a b (zfNat n) j := by
  have aux (S : Set ZFSet.{u}) (hf : S.Finite) (hs : ∀ j ∈ S, j ∈ W.O) :
      ∃ n : ℕ, ∀ j ∈ S, W.Tail a b (zfNat n) j := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨0, fun _ hj ↦ hj.elim⟩
    | @insert j S _ _ ih =>
      obtain ⟨n, hn⟩ := ih (fun _ hi ↦ hs _ (.inr hi))
      obtain ⟨m, hm, hh⟩ := ht j (hs _ (.inl rfl))
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
      refine ⟨max l n, fun i hi k hk hkb hx ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨hl, hn'⟩ := max_lt_iff.mp (zfNat_mem_iff.mp hx)
      rcases hi with rfl | hi
      · exact hh _ hk hkb (zfNat_mem_iff.mpr hl)
      · exact hn i hi _ hk hkb (zfNat_mem_iff.mpr hn')
  exact aux _ hf (fun _ hj ↦ hs hj)

private theorem opposite {N u : ZFSet.{u}} {C : W.Request N p} {H : W.Alternative}
    (h : Hull W.Q N) (ha : a ∈ W.κ) (han : a ∈ N) (hd : W.Prepared p)
    (hf : W.Fixed p H a (W.cut N)) (hp : p ∈ H.val) (hu : u ∈ H.val) (hc : C.Applied u)
    (hs : ∀ x, (Sum.inl C.k, x) ∉ W.list p (W.L a (W.cut N)) (W.cut N))
    (hr : ∀ j ∈ W.small N p, (W.change H).Row a (zfNat C.k) j) :
    ¬(W.change H).Row a (zfNat C.k) (W.cut N) := by
  let d := W.cut N
  have hn : d ∉ N := fun hm ↦ ZFSet.mem_irrefl d (ZFSet.mem_inter.mpr ⟨hm, h.cut⟩)
  let U := W.change H
  let i := ZFSet.pair W.O (zfNat C.k)
  have hm : read (natural C.k (· ∈ U.miss (U.r a) i)) (W.list p (W.L a d) d) = none := by
    apply read_none
    rintro ⟨k | j, x⟩ hx
    · intro he
      exact hs x ((show k = C.k from he) ▸ hx)
    · exact hr j ⟨W.below h.cut hx, (hd.down ha h.cut hf (hf.earlier hp) hx).used ha⟩
  obtain ⟨hmem, hb⟩ := hc _ (W.first (W.branch ha) d).1 _ h.cut hn hf.mem
  have he := (hb.2 a ha han rfl).1 _ hm
  have hv : (!W.T a d) = U.value (U.r a) i d := by
    apply U.row_read ha hu h.cut
    · rw [show U.L a d = W.L a d from hf.label]
      exact hmem
    · rw [show U.L a d = W.L a d from hf.label]
      exact he
  intro hh
  have hx : U.value (U.r a) i d = U.T a d := Classical.byContradiction fun hne ↦
    hh (U.mismatch.mpr hne)
  exact (Bool.not_eq_self _).mp (hv.trans (hx.trans hf.bit))

/-- No infinite internal set of rows is eventually correct at every split. -/
theorem rejects (hr : W.Branch r) (hy : Y ∈ W.N.carrier) (hs : Y ⊆ ZFSet.omega)
    (hu : ∀ m ∈ ZFSet.omega, ∃ k ∈ Y, m ∈ k) :
    ¬∀ j ∈ W.O, ∃ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, k ∈ Y → m ∈ k →
      j ∉ W.miss r (ZFSet.pair W.O k) := by
  obtain ⟨a, ha, rfl⟩ := W.scheduled hr
  obtain ⟨b, hb, rfl⟩ := W.scheduled (r := Y) ⟨hy, fun _ hk ↦ W.nat_lt (hs hk)⟩
  intro ht
  obtain ⟨N, h, hR, hw, han, hbn⟩ := (W.large_ready.and (W.large_rows.and
    ((W.large_mem (trans aleph2In_mem ha)).and (W.large_mem (trans aleph2In_mem hb))))).get
  obtain ⟨m, hm, hh⟩ := ht _ h.cut
  obtain ⟨p, hp, hd, hfix⟩ := (W.fix_tail ha hb hm h.cut hh).target ha
    (Set.finite_singleton (W.cut N)) (by simpa using h.cut)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨E, hen, -, hef, he⟩ := W.low_set h hp
  have heo : E ⊆ W.O := fun j hj ↦ (ZFSet.mem_inter.mp ((he j).mp hj).1).2
  have he' := IsFiniteIn.finite hef
  obtain ⟨n, hn⟩ := W.together (a := a) (b := b) ht he' heo
  obtain ⟨t, ht'⟩ := bound_list (W.list p (W.L a (W.cut N)) (W.cut N))
  let s := max l (max t n)
  obtain ⟨k, hk, hsk⟩ := hu _ (zfNat_mem_omega s)
  have hk' := hs hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk'
  have hnk := (max_lt_iff.mp (max_lt_iff.mp (zfNat_mem_iff.mp hsk)).2).2
  obtain ⟨v, hv, hw'⟩ := hw a ha han b hb hbn _
    ((mem_finSubsetsIn_iff aleph1In_mem).mpr ⟨heo, he'⟩) hen _ (zfNat_mem_omega s)
    ⟨_, hk', hk, hsk, fun j hj ↦ hn j hj _ hk' hk (zfNat_mem_iff.mpr hnk)⟩
  obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
  obtain ⟨C, H, hkv, -, hp', ⟨hbv, hsv, hev⟩, u, hu', hc⟩ :=
    hR.redirect hp hd hw' v ∅ (by simp) (by simp)
  subst v
  obtain ⟨hl, htn⟩ := max_lt_iff.mp (zfNat_mem_iff.mp hsv)
  obtain ⟨htv, -⟩ := max_lt_iff.mp htn
  obtain ⟨h1, h2⟩ := hfix H hp'
  exact W.opposite h ha han hd (h2 _ rfl) hp' hu' hc
    (fun x hx ↦ htv.not_ge (ht' _ x hx)) (fun j hj ↦ hev _ ((he j).mpr hj))
    (h1 _ hv hbv (zfNat_mem_iff.mpr hl))

end TopologyByExample.OpenProblems.Resolved.Dow.Run
