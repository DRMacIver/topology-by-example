/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairModel
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.AlphaModels.Catching

/-!
# Names for finite measures which test a fair sequence

Fairness of a sequence is expressed by countably many relations between the members of the sequence
and the codes of finite measures: the sequence is fair if and only if each of them catches the sets
of codes (`fair_iff`). So the theorem on limit stages `catches_limit` applies to fair sequences. For
successor steps, a condition forces that a named set meets all rows of a relation
(`exists_forces_rows`), and the relation `stemRel` between a stem and a finite measure says that
some condition with this stem puts the measure into the given set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

/-! ### Fair sequences and sets which are hit -/

/-- The number codes a measure on the numbers from `m` on. -/
private def Far (m : ℕ) (j : ZFSet.{u}) : Prop := ∃ f : Code, IsCode m f ∧ j = zfNat (encode f)

private theorem exists_test {M : Set ZFSet.{u}} [TransitiveModel M] {X O : ZFSet.{u}} (hX : X ∈ M)
    (hO : O ∈ M) (b : ℕ) : ∃ H ∈ M, ∀ η ∈ O, ∀ n : ℕ, ZFSet.pair η (zfNat n) ∈ H ↔
      ∃ f : Code, n = encode f ∧ Lin zeroCode zeroCode f (b + 1) (row X η) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hpw := powersetIn_mem hw
  obtain ⟨D, hD, hDi⟩ := exists_definable (R := fun G _ (n : ℕ) ↦ ∃ f : Code, n = encode f ∧
    Lin zeroCode zeroCode f (b + 1) G) (PAr.ex (P := fun G _ (n : ℕ) (f : Code) ↦ n = encode f ∧
      Lin zeroCode zeroCode f (b + 1) G) (PAr.and (by parith) (par_lin.{u}.comp
        (f := fun p : ℕ × Code ↦ ((zeroCode, zeroCode, p.2), b + 1)) (by parith))))
  have hD := hD M
  have hDi (n : ℕ) (G : Set ℕ) : D (zfNat n) (natSet G) (natSet G) ↔ ∃ f : Code, n = encode f ∧
      Lin zeroCode zeroCode f (b + 1) G := (hDi _ _ _).trans (by simp)
  refine ⟨_, pairSep_mem (P := fun η n ↦ ∃ x ∈ powersetIn M ZFSet.omega.{u},
    (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair η j ∈ X) ∧ D n x x) (by zfdef [hD]) hO hw,
    fun η hη n ↦ ?_⟩
  have hr : natSet (row X η) ∈ M := row_mem hX (TransitiveModel.trans hO hη)
  rw [ZFSet.mem_pairSep, ← hDi]
  constructor
  · rintro ⟨η', -, n', -, he, x, hx, hxr, hd⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl : x = natSet (row X η) := by
      ext j
      constructor
      · intro hj
        have hjw := ((mem_powersetIn hw).mp hx).2 hj
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjw
        exact zfNat_mem_natSet.mpr ((hxr _ hjw).mp hj)
      · intro hj
        have hjw := natSet_subset _ hj
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjw
        exact (hxr _ hjw).mpr (zfNat_mem_natSet.mp hj)
    exact hd
  · refine fun h ↦ ⟨η, hη, _, zfNat_mem_omega n, rfl, _, (mem_powersetIn hw).mpr
      ⟨hr, natSet_subset _⟩, fun j hj ↦ ?_, h⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact zfNat_mem_natSet

/-- A sequence is fair if and only if it catches the sets of measures on all final segments, for
each error. -/
private theorem fair_iff {N : Set ZFSet.{u}} [TransitiveModel N] {X O : ZFSet.{u}}
    {H : ℕ → ZFSet.{u}} (hH : ∀ b, ∀ η ∈ O, ∀ n : ℕ, ZFSet.pair η (zfNat n) ∈ H b ↔
      ∃ f : Code, n = encode f ∧ Lin zeroCode zeroCode f (b + 1) (row X η)) :
    Fair N X O ↔ ∀ b, Catches N Far (H b) O := by
  refine forall_congr' fun b ↦ ⟨fun h W hW hr ↦ ?_, fun h T hT hr ↦ ?_⟩
  · obtain ⟨ξ, hξ, hc⟩ := h {n | zfNat n ∈ W} (mem_reals (P := fun n ↦ n ∈ W) (by zfdef)
      fun _ ↦ Iff.rfl) fun m ↦ by
        obtain ⟨_, -, ⟨f, hf, rfl⟩, hW⟩ := hr m
        exact ⟨f, hf, hW⟩
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨f, hf, hl⟩ := hc η hη hlt
    exact ⟨_, zfNat_mem_omega _, hf, (hH b η hη _).mpr ⟨f, rfl, hl⟩⟩
  · obtain ⟨ξ, hξ, hc⟩ := h (natSet T) hT fun m ↦ by
      obtain ⟨f, hf, hT⟩ := hr m
      exact ⟨_, zfNat_mem_omega _, ⟨f, hf, rfl⟩, zfNat_mem_natSet.mpr hT⟩
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨j, hj, hjT, hjH⟩ := hc η hη hlt
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨f, rfl, hl⟩ := (hH b η hη _).mp hjH
    exact ⟨f, zfNat_mem_natSet.mp hjT, hl⟩

/-- A condition which forces the named set to meet all rows of a relation. -/
private theorem exists_forces_rows {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {Γ : ZFSet.{u}} (h : Hechler.IsCode P Γ) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {E : ZFSet.{u}} (hEM : E ∈ M) (ho : ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair m j ∈ E ∧ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) :
    ∃ p ∈ G, ∀ m ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, P.Le r p → ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair m j ∈ E ∧ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Compat r q := by
  let D := ZFSet.sep (fun r ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair m j ∈ E →
    ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧
      ZFSet.pair s q ∈ P.le) P.P
  have hD : D ∈ M := by
    have hw : ZFSet.omega.{u} ∈ M := omega_mem
    have h1 := P.P_mem
    have h2 := P.le_mem
    have h3 := h.mem
    exact sep_mem_of_definable (by zfdef) P.P_mem
  obtain ⟨p, hp, -, hav⟩ := b3_exists_cond_avoiding_of_generic P hG hG.one_mem hD
    fun r hr hrG ↦ by
      obtain ⟨-, m, hm, hno⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨j, hj, hmj, q, hq, hjq⟩ := ho m hm
      obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hrG hq
      exact hno j hj hmj q (hG.subset hq) hjq ⟨s, hG.subset hs, hsr, hsq⟩
  refine ⟨p, hp, fun m hm r hr hrp ↦ ?_⟩
  by_contra hno
  refine hav r hr hrp (ZFSet.mem_sep.mpr ⟨hr, m, hm, fun j hj hmj q hq hjq hs ↦ ?_⟩)
  exact hno ⟨j, hj, hmj, q, hjq, hs⟩

/-- The pairs of a number and a code of a measure on the corresponding final segment. -/
private theorem exists_rows (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ E ∈ M, ∀ m : ℕ, ∀ j, ZFSet.pair (zfNat m) j ∈ E ↔ Far m j := by
  have h𝒩 : ArithClosed (reals M) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := M) Primrec₂.natPair
  let S : Set ℕ := {n | ∃ a : ℕ × Code, n = encode a ∧ IsCode a.1 a.2}
  have hS : S ∈ reals M := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Code → Prop, Ar (reals M) Q ∧ ∀ a, IsCode a.1 a.2 ↔ Q a :=
      ⟨_, ar_isCode h𝒩, fun _ ↦ Iff.rfl⟩
    have : Ar (reals M) fun n : ℕ ↦ ∃ a : ℕ × Code, n = encode a ∧ Q a := by arith h𝒩 [hQ]
    simpa [Ar, S, h] using this
  have hS' : natSet S ∈ M := hS
  refine ⟨_, pairSep_mem (P := fun m j ↦ ∃ c ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair m j) c ∈ π ∧ c ∈ natSet S) (by zfdef) hw hw, fun m j ↦ ?_⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨m', -, j', hj, he, c, hc, hp, hcS⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain rfl := (hpi _ _ _).mp hp
    obtain ⟨⟨m', f⟩, hn, hf⟩ := zfNat_mem_natSet.mp hcS
    obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp (show Nat.pair m j = Nat.pair m' (encode f) from hn)
    subst h1 h2
    exact ⟨f, hf, rfl⟩
  · rintro ⟨f, hf, rfl⟩
    exact ⟨_, zfNat_mem_omega m, _, zfNat_mem_omega _, rfl, _, zfNat_mem_omega _,
      (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr ⟨(m, f), rfl, hf⟩⟩

/-- The codes of the pairs of a stem and a measure such that `Pos` relates the measure to a
condition with this stem. -/
@[expose] def stemRel (N : Set ZFSet.{u}) (Pos O e : ZFSet.{u}) : Set ℕ :=
  {n | ∃ (t : List Str) (f : Code), n = encode (t, f) ∧
    ∃ ξ ∈ O, ZFSet.pair (zfNat (encode f)) ξ ∈ Pos ∧
      ∃ U ∈ reals N, ZFSet.pair ξ (natSet U) ∈ e ∧ IsStem U t ∧ Cond U}

/-- The relation between stems and measures belongs to the model. -/
theorem stemRel_mem {N : Set ZFSet.{u}} [TransitiveModel N] {Pos O e : ZFSet.{u}}
    (hPos : Pos ∈ N) (hON : O ∈ N) (he : e ∈ N) : stemRel N Pos O e ∈ reals N := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have hpw := powersetIn_mem hwN
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  obtain ⟨D, hD, hDi⟩ := exists_definable (R := fun G _ (n : ℕ) ↦
    ∃ t : List Str, n = encode t ∧ IsStem G t ∧ Cond G) (PAr.ex
      (P := fun G _ (n : ℕ) (t : List Str) ↦ n = encode t ∧ IsStem G t ∧ Cond G)
        (PAr.and (by parith) ((par_isStem_left.{u} .snd).and par_cond)))
  have hD := hD N
  have hDi (n : ℕ) (G : Set ℕ) : D (zfNat n) (natSet G) (natSet G) ↔
      ∃ t : List Str, n = encode t ∧ IsStem G t ∧ Cond G := (hDi _ _ _).trans (by simp)
  let C : Set ℕ := {n | ∃ f : Code, n = encode f}
  have hC : C ∈ reals N := by
    have : Ar (reals N) fun n : ℕ ↦ ∃ f : Code, n = encode f := by arith h𝒩
    simpa [Ar, C] using this
  have hC' : natSet C ∈ N := hC
  refine mem_reals (P := fun n ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair a c) n ∈ π ∧ c ∈ natSet C ∧ ∃ ξ ∈ O,
      ZFSet.pair c ξ ∈ Pos ∧ ∃ x ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair ξ x ∈ e ∧ D a x x)
    (by zfdef [hD]) fun n ↦ ?_
  constructor
  · rintro ⟨a, ha, c, hc, hp, hcC, ξ, hξ, hcξ, x, hx, hξx, hd⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨hx, hxw⟩ := (mem_powersetIn hwN).mp hx
    obtain ⟨U, rfl⟩ := exists_natSet hxw
    obtain rfl := (hpi _ _ _).mp hp
    obtain ⟨f, rfl⟩ := zfNat_mem_natSet.mp hcC
    obtain ⟨t, rfl, hd'⟩ := (hDi _ _).mp hd
    exact ⟨t, f, rfl, ξ, hξ, hcξ, U, hx, hξx, hd'⟩
  · rintro ⟨t, f, rfl, ξ, hξ, hcξ, U, hU, hξU, hd⟩
    exact ⟨_, zfNat_mem_omega (encode t), _, zfNat_mem_omega (encode f), (hpi _ _ _).mpr rfl,
      zfNat_mem_natSet.mpr ⟨f, rfl⟩, ξ, hξ, hcξ, _, (mem_powersetIn hwN).mpr
        ⟨hU, natSet_subset _⟩, hξU, (hDi _ _).mpr ⟨t, rfl, hd⟩⟩

end TopologyByExample.Forcing.SummableLaver
