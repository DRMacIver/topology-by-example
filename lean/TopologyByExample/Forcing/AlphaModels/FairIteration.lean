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
# Fair sequences in finite support iterations

A fair sequence of the ground model remains fair in each finite support iteration whose iterands
are copies of the poset of strings (`fair_iteration`). For the successor step, the relation `A`
between a stem and a finite measure says that some condition with this stem, together with the
generic filter for the earlier stages, puts the measure into the given set. For limit stages see
`catches_limit`.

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
private def stemRel (N : Set ZFSet.{u}) (Pos O e : ZFSet.{u}) : Set ℕ :=
  {n | ∃ (t : List Str) (f : Code), n = encode (t, f) ∧
    ∃ ξ ∈ O, ZFSet.pair (zfNat (encode f)) ξ ∈ Pos ∧
      ∃ U ∈ reals N, ZFSet.pair ξ (natSet U) ∈ e ∧ IsStem U t ∧ Cond U}

private theorem stemRel_mem {N : Set ZFSet.{u}} [TransitiveModel N] {Pos O e : ZFSet.{u}}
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

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- One step of the iteration keeps a sequence fair. -/
private theorem step {X β : ZFSet.{u}} (hX : X ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    {e : ZFSet.{u}} (he : e ∈ (M.extend _ hK).carrier)
    (hcopy : IsRealCopy summablePoset (M.extend _ hK).carrier (fsEvalRel M.carrier (apply book β)
      (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))) (aleph1In M.carrier) e)
    (h : Fair (M.extend _ hK).carrier X (aleph1In M.carrier)) :
    Fair (M.extend _ hG).carrier X (aleph1In M.carrier) := by
  intro b T hT ho
  obtain ⟨Γ, hΓ, hΓx, -⟩ := exists_code M hb hbf hα hG hT
  let P := fsIterPoset M.carrier book hb hbf (insert β β) hα
  let K := FSCond.res M.carrier G β
  let N := (M.extend _ hK).carrier
  let R := fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) hK
  have hKs : genericSet (FSBook.before M hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαM := FSCond.stage_mem hα
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((mem_fsDomain hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  -- the relation between numbers and conditions of the last iterand
  let Pos := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q) (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  have hPos : Pos ∈ N := by
    let Pos' := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
      x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, (∃ r ∈ genericSet (FSBook.before M hb hbf hβ) K,
        r ⊆ p ∧ ∀ z ∈ p, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧ ZFSet.pair p q ∈ P.le)
      (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
    have hPos' : Pos' ∈ N := by
      have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.bex 7 (delta0_isRestrict 0 1 9)).and
          ((PureDelta0.pair_mem 8 1 0).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 10).and
            (PureDelta0.pair_mem 1 0 11))))))))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [ZFSet.omega, aleph1In M.carrier,
        P.P, genericSet (FSBook.before M hb hbf hβ) K, β, Γ, P.le] fun z hz ↦ ?_).of_iff
          fun _ _ ↦ Iff.rfl) (prod_mem (hsub hw) (hsub hO))
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [hsub hw, hsub hO, hsub P.P_mem, hKs, hsub (FSCond.stage_mem hβ'), hsub hΓ.mem,
        hsub P.le_mem]
    convert hPos' using 1
    ext x
    refine ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
    refine and_congr_right fun _ ↦ exists_congr fun j ↦ and_congr_right fun _ ↦
      exists_congr fun ξ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr ?_ (and_congr_right fun _ ↦ ?_)
    · constructor
      · exact fun hr ↦ ⟨_, (mem_genericSet hK.subset).mpr hr, isRestrict_iff.mpr rfl⟩
      · rintro ⟨r, hr, hrp⟩
        obtain rfl := isRestrict_iff.mp hrp
        exact (mem_genericSet hK.subset).mp hr
    · exact ⟨fun ⟨q, hq, hpq⟩ ↦ ⟨q, (hΓ.sub j q hq).2, hq, hpq⟩, fun ⟨q, _, hq, hpq⟩ ↦
        ⟨q, hq, hpq⟩⟩
  have hPosm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hj, h⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP, hr, hξ, hq⟩
  -- extension of one condition, or of two, to a prescribed last value
  have hext {p q ξ η ζ : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) (hpK : restrict p β ∈ K)
      (hqK : restrict q β ∈ K) (hpξ : ZFSet.pair β ξ ∈ p) (hqη : ZFSet.pair β η ∈ q)
      (h1 : ZFSet.pair ζ ξ ∈ R) (h2 : ZFSet.pair ζ η ∈ R) : ∃ w ∈ P.P, restrict w β ∈ K ∧
        ZFSet.pair β ζ ∈ w ∧ P.Le w p ∧ P.Le w q := by
    refine FSCond.exists_ext (hβ := hβ) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := FSCond.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨E, hE, hEm⟩ := exists_rows M.carrier
  obtain ⟨p₀, hp₀, hinf⟩ := exists_forces_rows hΓ hG hE fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨f, hf, hfT⟩ := ho m
    exact ⟨_, zfNat_mem_omega _, (hEm _ _).mpr ⟨f, hf, rfl⟩,
      (hΓx _ (zfNat_mem_omega _)).mp (zfNat_mem_natSet.mpr hfT)⟩
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- every condition below `ξ₀` allows a member of each row
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair m j ∈ E ∧
        ZFSet.pair j η ∈ Pos := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let D := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ j ∈ ZFSet.omega.{u}, ZFSet.pair m j ∈ E ∧ ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧
        ZFSet.pair r q ∈ P.le) ∧
      (u ⊆ r ∧ ∀ z ∈ r, z ∈ u ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β)) (fsDomain M.carrier β)
    have hPβ : fsDomain M.carrier β ∈ M.carrier := (FSBook.before M hb hbf hβ).P_mem
    have hD : D ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 0 3 4).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 7 0 10).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.pair_mem 2 0 6))))).and
            (delta0_isRestrict 1 0 8)))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [P.P, p, P.le, ZFSet.omega,
        m, Γ, β, E] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hPβ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [P.P_mem, trans P.P_mem hp, P.le_mem, hw, trans hw hm, hΓ.mem, FSCond.stage_mem hβ',
        hE]
    obtain ⟨v, hv, hvD, -⟩ := hK.meets_denseBelow hpK hD fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := fsIter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, hmj, q, hjq, s, hs, hsr, hsq⟩ := hinf m hm _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := fsIter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (FSBook.before M hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, hmj, q, (hΓ.sub j q hjq).2, hjq, hsq⟩,
          isRestrict_iff.mpr rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, hmj, q, hq, hjq, hrq⟩, hvr⟩ := ZFSet.mem_sep.mp hvD
    obtain rfl := isRestrict_iff.mp hvr
    obtain ⟨η, hη, hηξ⟩ := FSCond.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hmj, hPosm.mpr ⟨hj, r, hr, hv, hη, q, hjq, hrq⟩⟩
  -- the relation between stems and measures
  let A := stemRel N Pos (aleph1In M.carrier) e
  have hA : A ∈ reals N := stemRel_mem hPos (hsub hO) he
  obtain ⟨H, hH, hHm⟩ := exists_test hX hO b
  have h' : Fair N X (aleph1In N) := h1.symm ▸ h
  obtain ⟨ξ, hξ, hc⟩ := h'.exists_index (hsub hX) hA b
  rw [h1] at hξ hc
  refine ⟨ξ, hξ, fun η hη hξη ↦ ?_⟩
  by_contra! hno
  have hηM := TransitiveModel.trans hO hη
  let B := ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ H) ZFSet.omega
  have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef) hw
  obtain ⟨p, hp, hpp₀, hav⟩ := SummableLaver.exists_avoid M hΓ hG hB hp₀ fun j hj hjB q hq hjq ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨f, rfl, hl⟩ := (hHm η hη n).mp (ZFSet.mem_sep.mp hjB).2
    exact hno f (zfNat_mem_natSet.mp ((hΓx _ hj).mpr ⟨q, hq, hjq⟩)) hl
  obtain ⟨w, hw', hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw' hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw').2 _ _ _ hζ hζw]
    · exact hcopy.le_zero h0 hζ1
  obtain ⟨U, hU, hUc, hζU⟩ := hcopy.total ζ hζ1
  have hUc : Cond U := hUc
  obtain ⟨t, ht⟩ := hUc.1
  -- a condition with a prescribed stem and the union of two assignments
  have hunion {V V' : Set ℕ} (hV : V ∈ reals N) (hV' : V' ∈ reals N) (hs : Small V)
      (hs' : Small V') (v : List Str) : ∃ C ∈ reals N, Cond C ∧ IsStem C v ∧
        ∀ u, Av C u = Av V u ∪ Av V' u := by
    refine ⟨ofPair v fun u ↦ Av V u ∪ Av V' u, ofPair_mem h𝒩 v ?_, cond_ofPair v fun u ↦
      ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨hs u, hs' u⟩) (weight_union_le _ _),
      isStem_ofPair _ _, av_ofPair _ _⟩
    exact (Ar.or h𝒩 (ar_av h𝒩 hV) (ar_av h𝒩 hV')).of_iff fun _ ↦ Iff.rfl
  obtain ⟨⟨t', f⟩, hr, hfA, hl⟩ := hc t (fun m φ hφ hφs ↦ by
    obtain ⟨V, hV, hVc, hVt, hVa⟩ := hunion hφ hU hφs hUc.2 t
    obtain ⟨ζ₁, hζ₁, hζ₁V⟩ := hcopy.surj V hV hVc
    have hle : ZFSet.pair ζ₁ ζ ∈ R := (hcopy.le_iff _ hζ₁ _ hζ1 V hV U hU hVc hUc hζ₁V hζU).mpr
      ((le_iff_reach hVt ht).mpr ⟨fun u ↦ by rw [hVa]; exact Set.subset_union_right, .refl _ _⟩)
    obtain ⟨η', hη', j, hj, hmj, hjP⟩ := hex ζ₁ (hcopy.trans hζ₁ hζ1 hξ₀1 hle hζξ) _
      (zfNat_mem_omega m)
    obtain ⟨f, hf, rfl⟩ := (hEm _ _).mp hmj
    have hη'1 := (ZFSet.pair_mem_prod.mp (hRO hη')).1
    obtain ⟨V', hV', hVc', hηV⟩ := hcopy.total η' hη'1
    have hVc' : Cond V' := hVc'
    obtain ⟨t', ht'⟩ := hVc'.1
    have hle' := (le_iff_reach ht' hVt).mp
      ((hcopy.le_iff _ hη'1 _ hζ₁ V' hV' V hV hVc' hVc hηV hζ₁V).mp hη')
    exact ⟨(t', f), hle'.2.mono fun u ↦ by rw [hVa]; exact Set.subset_union_left, hf,
      t', f, rfl, η', hη'1, hjP, V', hV', hηV, ht', hVc'⟩) η hη hξη U hU hUc.2
  obtain ⟨t₁, f₁, he₁, ξ', hξ', hfξ, V, hV, hξV, hVt, hVc⟩ := hfA
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he₁)
  obtain ⟨-, p', hp', hpK', hpξ', q, hjq, hpq⟩ := hPosm.mp hfξ
  obtain ⟨C, hC, hCc, hCt, hCa⟩ := hunion hU hV hUc.2 hVc.2 t'
  obtain ⟨ζ₂, hζ₂, hζ₂C⟩ := hcopy.surj C hC hCc
  obtain ⟨x, hx, -, -, hxw, hxp⟩ := hext hw' hp' hwK hpK' hζ hpξ'
    ((hcopy.le_iff _ hζ₂ _ hζ1 C hC U hU hCc hUc hζ₂C hζU).mpr ((le_iff_reach hCt ht).mpr
      ⟨fun u ↦ by rw [hCa]; exact Set.subset_union_left, hr⟩))
    ((hcopy.le_iff _ hζ₂ _ hξ' C hC V hV hCc hVc hζ₂C hξV).mpr ((le_iff_reach hCt hVt).mpr
      ⟨fun u ↦ by rw [hCa]; exact Set.subset_union_right, .refl _ _⟩))
  exact hav _ (zfNat_mem_omega (encode f)) (ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _,
    (hHm η hη _).mpr ⟨f, rfl, hl⟩⟩) q hjq ⟨x, hx, P.le_trans hxw hwp, P.le_trans hxp hpq⟩

/-- A fair sequence of the ground model remains fair at every stage of the iteration. -/
theorem fair_iteration {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    (h0 : Fair M.carrier X (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        ∃ e ∈ (M.extend _ hK).carrier, IsRealCopy summablePoset (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Fair (M.extend _ hG).carrier X (aleph1In M.carrier) := by
  choose H hH hHm using exists_test hX (aleph1In_mem (M := M.carrier))
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine (fair_iff hHm).mpr fun b ↦ catches_limit M hb hbf (hH b) ((fair_iff hHm).mp h0 b) hα
      (fun β hβα hδ K hK ↦ (fair_iff hHm).mp ?_ b) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    obtain ⟨e, he, hc⟩ := (hbook β hβ).2 _ hL
    exact step M hb hbf hX hβ hδ (hbook β hβ).1 hK hL he hc (ih β hβα hβ' _ hL)

end Iteration

end TopologyByExample.Forcing.SummableLaver
