/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairModel
public import TopologyByExample.Forcing.Preservation.Hitting

/-!
# Names for finite measures which test a fair sequence

Fairness of a sequence is expressed by countably many relations between the members of the sequence
and sets of codes of finite measures (`FairTests`): the sequence is fair if and only if the large
sets of codes eventually hit each of them (`fair_iff`). So finite support iterations keep a fair
sequence if their iterands do.

The relation `stemRel` between a stem and a finite measure says that some condition with this stem
puts the measure into the given set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight RandomGuess Encodable CreatureQSet

/-! ### Fair sequences and sets which are hit -/

/-- The number codes a measure on the numbers from `m` on. -/
@[expose] def Far (m : ℕ) (j : ZFSet.{u}) : Prop := ∃ f : Code, IsCode m f ∧ j = zfNat (encode f)

theorem exists_test {M : Set ZFSet.{u}} [TransitiveModel M] {X O : ZFSet.{u}} (hX : X ∈ M)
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

/-- The pairs of a number and a code of a measure on the corresponding final segment. -/
theorem exists_rows (M : Set ZFSet.{u}) [TransitiveModel M] :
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

/-- The members of `E` are the sets of codes of the measures on the final segments of the natural
numbers, and `T` relates each `η ∈ O` to the set of codes of the measures which almost balance the
member of `X` with index `η`. -/
structure FairTests (X O : ZFSet.{u}) (b : ℕ) (E T : ZFSet.{u}) : Prop where
  far : ∀ P : ZFSet.{u} → Prop, (∀ e ∈ E, ∃ i ∈ e, P i) ↔
    ∀ m, ∃ f : Code, IsCode m f ∧ P (zfNat (encode f))
  hits : ∀ P : ZFSet.{u} → Prop, ∀ η ∈ O, (∀ a, ZFSet.pair η a ∈ T → ∃ i ∈ a, P i) ↔
    ∃ f : Code, P (zfNat (encode f)) ∧ Lin zeroCode zeroCode f (b + 1) (row X η)

theorem exists_fairTests {M : Set ZFSet.{u}} [TransitiveModel M] {X O : ZFSet.{u}} (hX : X ∈ M)
    (hO : O ∈ M) (b : ℕ) : ∃ E ∈ M, ∃ T ∈ M, FairTests X O b E T := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hp := powersetIn_mem hw
  obtain ⟨E, hE, hEm⟩ := exists_rows M
  obtain ⟨H, hH, hHm⟩ := exists_test hX hO b
  refine ⟨ZFSet.sep (fun e ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
      j ∈ e ↔ ZFSet.pair m j ∈ E) (powersetIn M ZFSet.omega), sep_mem_of_definable (by zfdef) hp,
    ZFSet.pairSep (fun η a ↦ ∀ j ∈ ZFSet.omega.{u}, j ∈ a ↔ ZFSet.pair η j ∈ H) O
      (powersetIn M ZFSet.omega), pairSep_mem (by zfdef) hO hp,
    fun P ↦ ⟨fun h m ↦ ?_, fun h e he ↦ ?_⟩, fun P η hη ↦ ⟨fun h ↦ ?_, fun ⟨f, hf, hl⟩ a ha ↦ ?_⟩⟩
  · have hm := zfNat_mem_omega.{u} m
    have hmM := TransitiveModel.trans hw hm
    obtain ⟨j, hj, hP⟩ := h (ZFSet.sep (fun j ↦ ZFSet.pair (zfNat m) j ∈ E) ZFSet.omega)
      (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨sep_mem_of_definable (by zfdef) hw,
        ZFSet.sep_subset⟩, _, hm, fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩)
    obtain ⟨f, hf, rfl⟩ := (hEm m j).mp (ZFSet.mem_sep.mp hj).2
    exact ⟨f, hf, hP⟩
  · obtain ⟨-, m, hm, he⟩ := ZFSet.mem_sep.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨f, hf, hP⟩ := h m
    exact ⟨_, (he _ (zfNat_mem_omega _)).mpr ((hEm m _).mpr ⟨f, hf, rfl⟩), hP⟩
  · have hηM := TransitiveModel.trans hO hη
    obtain ⟨j, hj, hP⟩ := h (ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ H) ZFSet.omega)
      (pair_mem_pairSep.mpr ⟨hη, (mem_powersetIn hw).mpr ⟨sep_mem_of_definable (by zfdef) hw,
        ZFSet.sep_subset⟩, fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩)
    obtain ⟨hj, hjH⟩ := ZFSet.mem_sep.mp hj
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨f, rfl, hl⟩ := (hHm η hη n).mp hjH
    exact ⟨f, hP, hl⟩
  · exact ⟨_, ((pair_mem_pairSep.mp ha).2.2 _ (zfNat_mem_omega _)).mpr
      ((hHm η hη _).mpr ⟨f, rfl, hl⟩), hf⟩

/-- A sequence is fair if and only if the sets of measures with members on all final segments
eventually hit its tests, for each error. -/
theorem fair_iff {N : Set ZFSet.{u}} [TransitiveModel N] {X O : ZFSet.{u}} {E T : ℕ → ZFSet.{u}}
    (h : ∀ b, FairTests X O b (E b) (T b)) :
    Fair N X O ↔ ∀ b, EventuallyHits N ZFSet.omega (E b) (T b) O := by
  refine forall_congr' fun b ↦ ⟨fun hf D hD _ hl ↦ ?_, fun ht S hS hl ↦ ?_⟩
  · obtain ⟨ξ, hξ, hc⟩ := hf {n | zfNat n ∈ D} (mem_reals (P := fun n ↦ n ∈ D) (by zfdef)
      fun _ ↦ Iff.rfl) (((h b).far _).mp hl)
    exact ⟨ξ, hξ, fun η hη hlt ↦ ((h b).hits _ η hη).mpr (hc η hη hlt)⟩
  · obtain ⟨ξ, hξ, hc⟩ := ht (natSet S) hS (natSet_subset _) (((h b).far _).mpr fun m ↦
      (hl m).imp fun f hf ↦ ⟨hf.1, zfNat_mem_natSet.mpr hf.2⟩)
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨f, hf, hl⟩ := ((h b).hits _ η hη).mp (hc η hη hlt)
    exact ⟨f, zfNat_mem_natSet.mp hf, hl⟩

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
