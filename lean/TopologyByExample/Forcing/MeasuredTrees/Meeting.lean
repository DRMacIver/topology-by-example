/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Enumeration
public import TopologyByExample.Forcing.PartitionForcing.Meeting

/-!
# Finite meetings by measured trees

The mass in a cone is itself a condition. At the end of fusion, below all nodes
of a given level, such cones are already below the corresponding members of the
dense set. This gives both finite meetings and continuous readings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PPointLimit Forcing.PartitionTight Forcing.RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {hV : M.carrier ⊆ V}
  {θ N D p q r a : ZFSet.{u}} {t : Str}

theorem tree_cone (hp : p ∈ (measured hV).P) (ht : t ∈ tree p) :
    (measured hV).Le (cond (cone (mass p) t)) p ∧
      tree (cond.{u} (cone (mass p) t)) = SplittingTrees.cone (tree p) t := by
  obtain ⟨hpV, hc⟩ := (mem_measured hV).mp hp
  have hm := (family_masses arithClosed_reals).cone_mem _ (mass_mem hpV hc) t ht
  have h0 : 0 < cone (mass p) t [] := cone_nil.symm ▸ ht
  have he := tree_cond.{u} hm.1 h0
  refine ⟨(measured_le hV).mpr ⟨cond_mem_measured hV hm h0, hp, ?_⟩, ?_⟩
  · rw [he]
    exact fun _ hs ↦ lt_of_lt_of_le hs (cone_le hc.nearlyFair.toIsMass)
  rw [he]
  ext s
  refine ⟨fun h ↦ ⟨lt_of_lt_of_le h (cone_le hc.nearlyFair.toIsMass),
    (comparable_of_cone h).symm⟩, fun ⟨hs, h⟩ ↦ ?_⟩
  change 0 < cone (mass p) t s
  by_cases h' : t <+: s
  · rwa [cone_of_prefix h']
  rw [cone, ite_eq_right h', ite_eq_left (h.resolve_right h')]
  exact ht

/-- Every positive descendant of the given node is in the indicated tree. -/
def BelowAt (q : ZFSet.{u}) (t : Str) (a : ZFSet.{u}) : Prop :=
  ∀ s, t <+: s → s ∈ tree q → s ∈ tree a

theorem BelowAt.mono (h : BelowAt q t a) (hr : tree r ⊆ tree q) : BelowAt r t a :=
  fun s hs hr' ↦ h s hs (hr hr')

theorem BelowAt.le (h : BelowAt q t a) (hq : q ∈ (measured hV).P) (ht : t ∈ tree q)
    (ha : a ∈ (measured hV).P) : (measured hV).Le (cond (cone (mass q) t)) a := by
  obtain ⟨hc, he⟩ := tree_cone hq ht
  refine (measured_le hV).mpr ⟨hc.mem_left, ha, ?_⟩
  rw [he]
  rintro s ⟨hs, h' | h'⟩
  · exact ((mem_measured hV).mp ha).2.isSplitting.down _ (h _ List.prefix_rfl ht) _ h'
  exact h _ h' hs

theorem BelowAt.compat (h : BelowAt q t a) (hq : q ∈ (measured hV).P) (ht : t ∈ tree q)
    (ha : a ∈ (measured hV).P) : (measured hV).Compat q a :=
  let hc := (tree_cone hq ht).1
  ⟨_, hc.mem_left, hc, h.le hq ht ha⟩

theorem exists_level (hq : q ∈ (measured hV).P) (L : ℕ) :
    ∃ t ∈ tree q, t.length = L := by
  have h := ((mem_measured hV).mp hq).2
  obtain ⟨t, -, he, ht⟩ := h.nearlyFair.exists_extension h.pos L
  exact ⟨_, ht, by simpa using he⟩

namespace Numbering

variable (e : Numbering V (N ∩ (measured hV).P))

/-- Pass from arithmetic fronts to a finite relation in the model. -/
theorem fronts (hD : D ∈ V) (hq : q ∈ (measured hV).P)
    (hf : ∀ n, Front e.A (e.task D n) (mass q)) :
    ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ, {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧
      ∃ L, ∀ t : Str, L ≤ t.length → t ∈ tree q →
        ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ BelowAt q t a := by
  have h := arithClosed_reals (V := V)
  obtain ⟨P, hP, ep⟩ : ∃ P : ℕ × Str → Prop, Ar (reals V) P ∧ ∀ i t, 0 < e.A i t ↔ P (i, t) :=
    ⟨_, e.ar_mass.pos h, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Z, hZ, ez⟩ : ∃ Z : ℕ × ℕ → Prop, Ar (reals V) Z ∧ ∀ i j, e.task D i j ↔ Z (i, j) :=
    ⟨_, e.ar_task hD, fun _ _ ↦ Iff.rfl⟩
  have hm := (mem_measured hV).mp hq
  obtain ⟨Q, hQ, eq⟩ : ∃ Q : Str → Prop, Ar (reals V) Q ∧ ∀ t, 0 < mass q t ↔ Q t :=
    ⟨_, (mass_mem hm.1 hm.2).2.pos h, fun _ ↦ Iff.rfl⟩
  obtain ⟨b, hb, hba⟩ := exists_choice h (R := fun n b ↦ ∃ L, ∀ t : Str,
    L ≤ t.length → 0 < mass q t → ∃ j ≤ b, e.task D n j ∧
      ∀ s : Str, t <+: s → 0 < mass q s → 0 < e.A j s)
    (by simp only [ep, ez, eq]; arith h [hP, hZ, hQ]) hf
  obtain ⟨O, hO, hO'⟩ := exists_rel (R := fun n j ↦ b n = j) hba
  let E := N ∩ (measured hV).P
  have hg := e.mem
  have hω := omega_mem (M := V)
  let A := ZFSet.pairSep (fun n a ↦ ZFSet.pair n a ∈ D ∧ ∃ l ∈ ZFSet.omega.{u},
    ZFSet.pair n l ∈ O ∧ ∃ j ∈ ZFSet.omega.{u}, j ⊆ l ∧ ZFSet.pair j a ∈ e.graph) ZFSet.omega E
  have hA : A ∈ V := pairSep_mem (by zfdef) hω e.carrier
  refine ⟨A, hA, fun z hz ↦ ?_, fun n ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨n, -, a, -, rfl, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact h
  · apply ((Set.finite_Iic (b n)).image e.x).subset
    intro a ha
    obtain ⟨n', -, a', -, he, -, l, -, hl, j, hj, hs, hg⟩ := ZFSet.mem_pairSep.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨i, k, hi, rfl, rfl⟩ := (hO' _ _).mp hl
    obtain rfl := zfNat_injective hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨_, zfNat_subset_iff.mp hs, e.eq hg⟩
  · obtain ⟨L, hl⟩ := hb n
    refine ⟨L, fun t ht ht' ↦ ?_⟩
    obtain ⟨j, hj, hd, ha⟩ := hl t ht ht'
    exact ⟨e.x j, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, e.hit j, rfl, hd,
      _, zfNat_mem_omega (b n), (hO' _ _).mpr ⟨_, _, rfl, rfl, rfl⟩, _, zfNat_mem_omega j,
      zfNat_subset_iff.mpr hj, e.pair j⟩, ha⟩

end Numbering

theorem exists_fronts (hm : Model V θ N) (hPN : (measured hV).P ∈ N) (hD : D ∈ V)
    (hd : ∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ (measured hV).P)
    (hdense : ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ (measured hV).P →
      ∃ a, ZFSet.pair n a ∈ D ∧ (measured hV).Le a r) (hpN : p ∈ N)
    (hp : p ∈ (measured hV).P) : ∃ q, (measured hV).Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧ ∃ L, ∀ t : Str, L ≤ t.length → t ∈ tree q →
        ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ BelowAt q t a := by
  have h := arithClosed_reals (V := V)
  have ha := arithModel hm ⟨_, hPN⟩
  have he := inter_mem hm.elem.1 (measured hV).P_mem
  obtain ⟨e⟩ := Numbering.exists_of_model hm he zfInter_subset_left
    (ZFSet.mem_inter.mpr ⟨hpN, hp⟩)
  obtain ⟨i, hi⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hpN, hp⟩)
  obtain ⟨q, hq, hs, h0, hf, -⟩ := exists_fusion h e.ar_mass (e.ar_task hD)
    (fun j ↦ (e.valid j).nearlyFair) (R := fun _ _ _ ↦ (1 : ℕ) = 1) (by arith h)
    (J := fun _ _ ↦ True) (u := (i, ())) trivial (fun n v _ ↦ by
      obtain ⟨m, hm', hm'', -⟩ := (family_masses ha.arithClosed).advance
        (D := e.task D) (A := e.A) (n := n) (e.mass_in ha v.1)
        (R := fun _ _ ↦ True) (fun m hm' h0 ↦ by
          obtain ⟨a, had, hal⟩ := hdense _ (zfNat_mem_omega n) _ (cond_mem_submodel ha hm')
            (cond_mem_measured hV (masses_submodel ha hm') h0)
          obtain ⟨j, rfl⟩ := e.surj (ZFSet.mem_inter.mpr (hd _ _ had))
          exact ⟨j, had, e.mass_in ha j, trivial, (e.valid j).pos,
            tree_cond hm'.1 h0 ▸ ((measured_le hV).mp hal).2.2⟩)
      have hm0 : 0 < m [] := by rw [hm''.2.1 [] (Nat.zero_le n)]; exact (e.valid _).pos
      obtain ⟨j, rfl⟩ := e.represents ha hm' hm0
      exact ⟨(j, ()), hm'', rfl⟩) (fun _ _ _ _ _ _ ↦ trivial)
  have h0' : 0 < q [] := h0.symm ▸ (e.valid i).pos
  have hqp := cond_mem_measured hV hq h0'
  refine ⟨_, (measured_le hV).mpr ⟨hqp, hp, ?_⟩, e.fronts hD hqp ?_⟩
  · rw [tree_cond hq.1 h0', ← hi]
    exact hs
  rw [mass_cond hq.1 h0']
  exact hf

/-- Measured trees meet countably many dense requirements by finite subsets. -/
theorem measured_finitelyMeeting (hV : M.carrier ⊆ V) :
    PartitionForcing.FinitelyMeeting V (measured hV) := by
  intro θ N hm hPN _ D hD hd hdense p hpN hp
  obtain ⟨q, hq, A, hA, ha, hf⟩ := exists_fronts hm hPN hD hd hdense hpN hp
  refine ⟨q, hq, A, hA, ha, fun n ↦ ⟨(hf n).1, fun r hr ↦ ?_⟩⟩
  obtain ⟨L, hL⟩ := (hf n).2
  obtain ⟨t, ht, rfl⟩ := exists_level hr.mem_left L
  have hs := ((measured_le hV).mp hr).2.2
  obtain ⟨a, ha', h⟩ := hL _ le_rfl (hs ht)
  exact ⟨a, ha', (h.mono hs).compat hr.mem_left ht (hd _ _ (ha ha')).2⟩

end TopologyByExample.MeasuredTrees
