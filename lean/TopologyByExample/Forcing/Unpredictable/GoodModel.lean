/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.Proper.CountableGeneric
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Countable submodels of the ground model at stationary many heights

Let `P` be a poset with the `ℵ₂`-chain condition which preserves `ω₁`, and let `G` be a generic
filter. In the generic extension there is a function `h` on `ω₁` such that each countable ordinal
`e` closed under `h` is the height `N ∩ ω₁` of a countable elementary submodel `N` of the ground
model which contains given parameters and for which `G` contains a generic condition. So a
stationary set of the extension contains the height of such a submodel, although it need not belong
to the ground model.

The submodels are the Skolem hulls of the sets `e ∪ a`, where the finite set `a` contains the
parameters. The chain condition is used as follows: a maximal antichain in one of these hulls has
size at most `ℵ₁`, so it is contained in the union of the hulls.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit CoherentNormality

section Meets

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {N : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A generic filter which meets each dense set of `N` inside `N` contains an `N`-generic
condition. -/
theorem exists_condition_of_meets (hN : N ∈ V) (hG : IsGeneric P G)
    (h : ∀ D ∈ N, D ⊆ P.P → P.IsDense D → ∃ d ∈ D, d ∈ N ∧ d ∈ G) :
    ∃ q ∈ G, IsNGenericIn V P N q := by
  have hle := definable_le P
  have hPM := P.P_mem
  have h1 : Definable1 V (IsNGenericIn V P N) := (definable2_isNGenericIn P).spec hN
  obtain ⟨q, hq, hq', -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ IsNGenericIn V P N q ∨ ∃ D ∈ N, (D ⊆ P.P ∧ ∀ p ∈ P.P, ∃ d ∈ D, P.Le d p) ∧
      ∀ d ∈ D, d ∈ N → ¬ ∃ r ∈ P.P, P.Le r q ∧ P.Le r d)
    (h1.or (by zfdef [hle])) fun p hp _ ↦ by
      by_cases hg : IsNGenericIn V P N p
      · exact ⟨p, hp, .refl hp, .inl hg⟩
      · have hg' : ∃ D ∈ N, D ⊆ P.P ∧ P.IsDense D ∧ ∃ v, P.Le v p ∧
            ∀ d ∈ D, d ∈ N → ¬ ∃ r ∈ P.P, P.Le r v ∧ P.Le r d := by
          by_contra hno
          push Not at hno
          refine hg ⟨hp, fun D hD hs hd v hle ↦ ?_⟩
          obtain ⟨d, hd, hdN, r, hr, h1, h2⟩ := hno D hD hs hd v hle
          exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, r, hr, h1, h2⟩
        obtain ⟨D, hD, hs, hd, v, hv, h'⟩ := hg'
        exact ⟨v, hv.mem_left, hv, .inr ⟨D, hD, ⟨hs, hd⟩, h'⟩⟩
  rcases hq' with hq' | ⟨D, hD, ⟨hs, hd⟩, h'⟩
  · exact ⟨q, hq, hq'⟩
  · obtain ⟨d, hdD, hdN, hdG⟩ := h D hD hs hd
    obtain ⟨r, hr, h1, h2⟩ := hG.directed hq hdG
    exact (h' d hdD hdN ⟨r, hG.subset hr, h1, h2⟩).elim

/-- A generic filter meets each maximal antichain of the ground model. -/
theorem meets_maxAntichain (hG : IsGeneric P G) {A : ZFSet.{u}} (hA : A ∈ V)
    (hm : P.IsMaxAntichain A) : ∃ d ∈ G, d ∈ A := by
  have hle := definable_le P
  obtain ⟨q, hq, ⟨d, hd, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ d ∈ A, P.Le q d) (by zfdef [hle]) fun p hp _ ↦ by
      obtain ⟨d, hd, r, hr, h1, h2⟩ := hm.2 p hp
      exact ⟨r, hr, h1, d, hd, h2⟩
  exact ⟨d, hG.upward hq h.mem_right h, hd⟩

end Meets

/-- Finitely many members of an ordinal without largest element have an upper bound in it. -/
theorem exists_bound {e : ZFSet.{u}} (ho : e.IsOrdinal) (hl : ∀ b ∈ e, ∃ c ∈ e, b ∈ c)
    (hne : ∃ b, b ∈ e) {s : Set ZFSet.{u}} (hs : s.Finite) (h : ∀ x ∈ s, x ∈ e) :
    ∃ b ∈ e, ∀ x ∈ s, x ∈ b := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨hne.choose, hne.choose_spec, fun _ h ↦ h.elim⟩
  | insert _ _ ih =>
    rename_i a s _ _
    obtain ⟨b, hb, hbs⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨c, hc, hac⟩ := hl a (h a (.inl rfl))
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hb) (ho.mem hc) with h' | rfl | h'
    · exact ⟨c, hc, fun x hx ↦ hx.elim (fun h ↦ h ▸ hac)
        fun hx ↦ (ho.mem hc).isTransitive _ h' (hbs x hx)⟩
    · exact ⟨b, hb, fun x hx ↦ hx.elim (fun h ↦ h ▸ hac) (hbs x)⟩
    · exact ⟨b, hb, fun x hx ↦ hx.elim (fun h ↦ h ▸ (ho.mem hb).isTransitive _ h' hac) (hbs x)⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- **Good submodels at club many heights.** -/
theorem exists_good_heights (hcc : HasAleph2CC M.carrier P) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) {xs : List ZFSet.{u}}
    (hxs : ∀ x ∈ xs, x ∈ M.carrier) :
    ∃ h ∈ (M.extend P hG).carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) h ∧
      ∀ e ∈ aleph1In M.carrier, ClosedUnder (aleph1In M.carrier) h e →
        ∃ θ N, Model M.carrier θ N ∧ (∀ x ∈ xs, x ∈ N) ∧ P.P ∈ N ∧ P.le ∈ N ∧
          powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ ∧
          (∀ α ∈ aleph1In M.carrier, α ∈ N ↔ α ∈ e) ∧
          ∃ q ∈ G, IsNGenericIn M.carrier P N q := by
  have := M.model
  have hPM := P.P_mem
  have hLM := P.le_mem
  have hwM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hwo := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨a, ha, haf, hae⟩ := exists_isFiniteIn_of_finite (M := M.carrier)
    (K := {x | x ∈ P.P :: P.le :: powersetIn M.carrier P.P :: aleph1In M.carrier :: xs})
    (List.finite_toSet _) fun y hy ↦ by
      simp only [Set.mem_ofPred_eq, List.mem_cons] at hy
      rcases hy with rfl | rfl | rfl | rfl | hy
      exacts [hPM, hLM, powersetIn_mem hPM, hwM, hxs y hy]
  obtain ⟨θ, hθ, hθr, hθ1, haH⟩ := exists_regular_uncountable_cardinal_with ha
  let H := heredCardLtIn M.carrier θ
  have hHM : H ∈ M.carrier := heredCardLtIn_mem hθ
  have hHt : ZFSet.IsTransitive H := heredCardLtIn_isTransitive hθ hθr.1
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := M.carrier) hHM
  let Nm (e : ZFSet.{u}) : ZFSet.{u} := skolemHull H R (e ∪ a)
  have hin {y : ZFSet.{u}} (hy : y ∈ P.P :: P.le :: powersetIn M.carrier P.P ::
      aleph1In M.carrier :: xs) : y ∈ a := (hae y).mpr hy
  have haH' : a ⊆ H := fun y hy ↦ hHt.mem_trans hy haH
  have hwH : aleph1In M.carrier ⊆ H := fun y hy ↦ hHt.mem_trans hy (haH' (hin (by simp)))
  have hXH {e : ZFSet.{u}} (he : e ⊆ aleph1In M.carrier) : e ∪ a ⊆ H := fun y hy ↦
    (ZFSet.mem_union.mp hy).elim (fun h ↦ hwH (he h)) (haH' ·)
  have hbase {e : ZFSet.{u}} (he : e ⊆ aleph1In M.carrier) : e ∪ a ⊆ Nm e :=
    skolemHull_subset_base (hXH he)
  have helem (e : ZFSet.{u}) : IsElemSubmodel H (Nm e) :=
    ⟨skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩
  have hsub {e : ZFSet.{u}} (he : e ∈ aleph1In M.carrier) : e ⊆ aleph1In M.carrier :=
    hwo.isTransitive _ he
  have hNmM {e : ZFSet.{u}} (he : e ∈ aleph1In M.carrier) : Nm e ∈ M.carrier :=
    skolemHull_mem_general hHM hR (union_mem (trans hwM he) ha)
  have hNmc {e : ZFSet.{u}} (he : e ∈ aleph1In M.carrier) : IsCountableIn M.carrier (Nm e) :=
    isCountableIn_skolemHull hHM hR (union_mem (trans hwM he) ha) (hXH (hsub he)) hWO
      (isCountableIn_union (trans hwM he) ha (isCountableIn_of_mem_aleph1In he)
        (isCountableIn_of_isFiniteIn ha haf))
  have hmono {e e' : ZFSet.{u}} (h : e ⊆ e') (he' : e' ⊆ aleph1In M.carrier) : Nm e ⊆ Nm e' :=
    skolemHull_mono (hXH (fun _ hx ↦ he' (h hx))) (hXH he') fun y hy ↦
      ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hy).imp (h ·) id)
  -- Each member of a hull belongs to the hull of an earlier ordinal.
  have hcont {e y : ZFSet.{u}} (he : e ⊆ aleph1In M.carrier) (heo : e.IsOrdinal)
      (hl : ∀ b ∈ e, ∃ c ∈ e, b ∈ c) (hne : ∃ b, b ∈ e) (hy : y ∈ Nm e) : ∃ b ∈ e, y ∈ Nm b := by
    obtain ⟨s, hs, hys⟩ := skolemHull_finite_char (fun _ h ↦ hwH (he h)) haH' y hy
    obtain ⟨n, -, hsf⟩ := mem_finSeqs.mp hs
    obtain ⟨b, hb, hbs⟩ := exists_bound heo hl hne (finite_ran_of_mem_finSeqs hs)
      fun x hx ↦ by
        obtain ⟨i, hi⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp (hsf.1 hi)).2
    have hbw := hsub (he hb)
    have hrb : ran s ⊆ b := fun x hx ↦ hbs x hx
    exact ⟨b, hb, skolemHull_mono (hXH fun x hx ↦ hbw (hrb hx)) (hXH hbw) (fun z hz ↦
      ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp (hrb ·) id)) hys⟩
  have hin' {e y : ZFSet.{u}} (he : e ⊆ aleph1In M.carrier) (hy : y ∈ P.P :: P.le ::
      powersetIn M.carrier P.P :: aleph1In M.carrier :: xs) : y ∈ Nm e :=
    hbase he (ZFSet.mem_union.mpr (.inr (hin hy)))
  let W := (M.extend P hG).carrier
  have : TransitiveModel W := (M.extend P hG).model
  have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  obtain ⟨T, hT, hTf, hTd, hTa⟩ := mkFuncIn_mem hwM (F := Nm) (fun e he ↦ hNmM he) (by
    have hS := definable2_skolemHull hHM hR
    have h : Definable2 M.carrier fun e Y ↦ ∃ X ∈ M.carrier, (∀ z ∈ X, z ∈ e ∨ z ∈ a) ∧
        (∀ z ∈ e, z ∈ X) ∧ (∀ z ∈ a, z ∈ X) ∧ Y = skolemHull H R X := by zfdef [hS]
    refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, union_mem (hρ 0) ha, fun z hz ↦
      ZFSet.mem_union.mp hz, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz), fun z hz ↦
      ZFSet.mem_union.mpr (.inr hz), h⟩⟩
    rintro ⟨X, -, h1, h2, h3, h4⟩
    have : X = ρ 0 ∪ a := ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_union.mpr (h1 z hz), fun hz ↦
      (ZFSet.mem_union.mp hz).elim (h2 z) (h3 z)⟩
    rw [h4, this])
  have hTm {e Y : ZFSet.{u}} (he : e ∈ aleph1In M.carrier) : ZFSet.pair e Y ∈ T ↔ Y = Nm e := by
    rw [← hTa e he]
    refine ⟨fun h ↦ (apply_eq_of_mem hTf h).symm, ?_⟩
    rintro rfl
    exact pair_apply_mem hTf (hTd.symm ▸ he)
  let g := genericSet P G
  have hg : g ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm (p : ZFSet.{u}) : p ∈ g ↔ p ∈ G := mem_genericSet hG.subset
  have hlim {b : ZFSet.{u}} (hb : b ∈ aleph1In M.carrier) : ∃ c ∈ aleph1In M.carrier, b ∈ c :=
    ⟨_, isLimitOrdinal_aleph1In.2.2 b hb, ZFSet.mem_insert b b⟩
  -- A dense set in a hull meets the generic filter in a later hull.
  have hmeet {b D : ZFSet.{u}} (hb : b ∈ aleph1In M.carrier) (hD : D ∈ Nm b) (hs : D ⊆ P.P)
      (hd : P.IsDense D) : ∃ c ∈ aleph1In M.carrier, ∃ d ∈ D, d ∈ Nm c ∧ d ∈ G := by
    obtain ⟨A, hA, hAm, hAD⟩ := elemSubmodel_exists_maxAntichain_in hθ hθr (helem b) P
      (hin' (hsub hb) (by simp)) (hin' (hsub hb) (by simp)) hD hs hd
    have hAH := (helem b).1 hA
    have hAM := ((mem_heredCardLtIn hθ hθr.1).mp hAH).1
    obtain ⟨d, hdG, hdA⟩ := meets_maxAntichain hG hAM hAm
    have hrefl : aleph1In M.carrier ⊆ aleph1In M.carrier := fun _ h ↦ h
    have hdN : d ∈ Nm (aleph1In M.carrier) := by
      have hAN := hmono (hsub hb) hrefl hA
      have hw : ZFSet.omega.{u} ∈ θ := hθr.1.1.isTransitive.mem_trans omega_mem_aleph1In hθ1
      obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hAM hwM hdA (hcc A hAM hAm.1)
      have hfH : f ∈ H := subset_mem_heredCardLtIn_of_mem hθ hθr.1 hf
        (prod_mem_heredCardLtIn hθ hθr hw (haH' (hin (by simp))) hAH) hfs.1.1
      have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsSurjection (ρ 1) (ρ 2) (ρ 0)) :=
        ((PureDelta0.isFunc 1 2 0).and
          (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).of_iff
            fun _ ↦ Iff.rfl
      obtain ⟨φ, -, hφ⟩ := hS
      let ρ : ℕ → ZFSet.{u} := fun | 0 => aleph1In M.carrier | _ => A
      have hρ (i) : ρ i ∈ Nm (aleph1In M.carrier) := by
        cases i
        exacts [hin' hrefl (by simp [ρ]), hAN]
      have hρH (x : ZFSet.{u}) (hx : x ∈ H) (i) : envCons x ρ i ∈ H := by
        cases i
        exacts [hx, (helem _).1 (hρ _)]
      have htr : ∀ x ∈ {z | z ∈ H}, ∀ y ∈ x, y ∈ {z | z ∈ H} := fun x hx y hy ↦ hHt.mem_trans hy hx
      obtain ⟨f', hf', hr⟩ := elemSubmodel_witness (helem _) hρ (φ := φ)
        ⟨f, hfH, (hφ _ (fun _ _ h h' ↦ htr _ h _ h') _ (hρH f hfH)).mpr hfs⟩
      have hs' : IsSurjection (aleph1In M.carrier) A f' :=
        (hφ _ (fun _ _ h h' ↦ htr _ h _ h') _ (hρH f' ((helem _).1 hf'))).mp hr
      obtain ⟨ξ, hξ, hξd⟩ := hs'.2 d hdA
      have hf'f := isFunction_of_isFunc hs'.1
      rw [← apply_eq_of_mem hf'f hξd]
      exact elemSubmodel_apply_mem hθ hθr (helem _) hf'
        (hbase hrefl (ZFSet.mem_union.mpr (.inl hξ))) hf'f (mem_dom.mpr ⟨_, hξd⟩)
    obtain ⟨c, hc, hdc⟩ := hcont hrefl hwo (fun b hb ↦ hlim hb) ⟨b, hb⟩ hdN
    exact ⟨c, hc, d, hAD hdA, hdc, hdG⟩
  have hTW := hMW hT
  have hwW : aleph1In M.carrier ∈ W := hMW hwM
  have hPW := hMW hPM
  have hLW := hMW hLM
  have hbound {b : ZFSet.{u}} (hb : b ∈ aleph1In M.carrier) : ∃ c ∈ aleph1In M.carrier,
      b ∈ c ∧ ∀ Y ∈ W, ZFSet.pair b Y ∈ T → (∀ α ∈ aleph1In M.carrier, α ∈ Y → α ∈ c) ∧
        ∀ D ∈ Y, D ⊆ P.P → (∀ p ∈ P.P, ∃ d ∈ D, ZFSet.pair d p ∈ P.le) →
          ∃ c' ∈ c, ∃ Z ∈ W, ZFSet.pair c' Z ∈ T ∧ ∃ d ∈ D, d ∈ Z ∧ d ∈ g := by
    have hbN := hNmM hb
    have hbNW := hMW hbN
    have hcW : IsCountableIn W (Nm b) := let ⟨f, hf, h⟩ := hNmc hb; ⟨f, hMW hf, h⟩
    obtain ⟨α, hα, hα'⟩ := exists_countable_bound hbNW hcW
      (R := fun D c ↦ (D ∈ aleph1In M.carrier → D ∈ c) ∧ (D ⊆ P.P →
        (∀ p ∈ P.P, ∃ d ∈ D, ZFSet.pair d p ∈ P.le) →
          ∃ Z ∈ W, ZFSet.pair c Z ∈ T ∧ ∃ d ∈ D, d ∈ Z ∧ d ∈ g)) (by zfdef) fun D hD ↦ by
      rw [h1]
      obtain ⟨c₁, hc₁, h₁⟩ : ∃ c ∈ aleph1In M.carrier, D ∈ aleph1In M.carrier → D ∈ c := by
        by_cases h : D ∈ aleph1In M.carrier
        · obtain ⟨c, hc, h'⟩ := hlim h
          exact ⟨c, hc, fun _ ↦ h'⟩
        · exact ⟨b, hb, fun h' ↦ (h h').elim⟩
      by_cases h : D ⊆ P.P ∧ P.IsDense D
      · obtain ⟨c₂, hc₂, d, hd, hdN, hdG⟩ := hmeet hb hD h.1 h.2
        have hu := union_mem_aleph1In hc₁ hc₂
        refine ⟨c₁ ∪ c₂, hu, fun h ↦ ZFSet.mem_union.mpr (.inl (h₁ h)), fun _ _ ↦
          ⟨_, hMW (hNmM hu), (hTm hu).mpr rfl, d, hd, ?_, (hgm d).mpr hdG⟩⟩
        exact hmono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (hsub hu) hdN
      · exact ⟨c₁, hc₁, h₁, fun hs hd ↦ (h ⟨hs, hd⟩).elim⟩
    rw [h1] at hα
    obtain ⟨c, hc, hbc⟩ := hlim hb
    have hu := union_mem_aleph1In hα hc
    refine ⟨α ∪ c, hu, ZFSet.mem_union.mpr (.inr hbc), fun Y _ hY ↦ ?_⟩
    obtain rfl := (hTm hb).mp hY
    refine ⟨fun β hβ hβN ↦ ?_, fun D hD hs hd ↦ ?_⟩
    · obtain ⟨γ, hγ, h, -⟩ := hα' β hβN
      exact ZFSet.mem_union.mpr (.inl ((hwo.mem hα).isTransitive _ hγ (h hβ)))
    · obtain ⟨γ, hγ, -, h⟩ := hα' D hD
      exact ⟨γ, ZFSet.mem_union.mpr (.inl hγ), h hs hd⟩
  obtain ⟨h, hh, hhf, hhr⟩ := Singular.select_rel hwW hwW (by zfdef) fun b hb ↦ hbound hb
  refine ⟨h, hh, hhf, fun e he ⟨⟨b₀, _, hb₀⟩, hcl⟩ ↦ ?_⟩
  have hew := hsub he
  have heo := hwo.mem he
  have hstep {b : ZFSet.{u}} (hb : b ∈ e) : ∃ c ∈ e, ZFSet.pair b c ∈ h := by
    obtain ⟨c, hc, -⟩ := hhf.2 b (hew hb)
    exact ⟨c, hcl b hb c (ZFSet.pair_mem_prod.mp (hhf.1 hc)).2 hc, hc⟩
  have hel : ∀ b ∈ e, ∃ c ∈ e, b ∈ c := fun b hb ↦ by
    obtain ⟨c, hc, h⟩ := hstep hb
    exact ⟨c, hc, (hhr b c h).1⟩
  have hm : Model M.carrier θ (Nm e) := ⟨hθ, hθr, hθ1, hNmM he, hNmc he, helem e⟩
  refine ⟨θ, Nm e, hm, fun x hx ↦ hin' hew (by simp [hx]), hin' hew (by simp),
    hin' hew (by simp), haH' (hin (by simp)), fun α hα ↦ ⟨fun h ↦ ?_, fun h ↦
      hbase hew (ZFSet.mem_union.mpr (.inl h))⟩, exists_condition_of_meets hm.elem.1 hG
        fun D hD hs hd ↦ ?_⟩
  · obtain ⟨b, hb, hαb⟩ := hcont hew heo hel ⟨b₀, hb₀⟩ h
    obtain ⟨c, hc, hbc⟩ := hstep hb
    exact heo.isTransitive _ hc
      (((hhr b c hbc).2 _ (hMW (hNmM (hew hb))) ((hTm (hew hb)).mpr rfl)).1 α hα hαb)
  · obtain ⟨b, hb, hDb⟩ := hcont hew heo hel ⟨b₀, hb₀⟩ hD
    obtain ⟨c, hc, hbc⟩ := hstep hb
    obtain ⟨c', hc', Z, -, hZ, d, hdD, hdZ, hdg⟩ := ((hhr b c hbc).2 _ (hMW (hNmM (hew hb)))
      ((hTm (hew hb)).mpr rfl)).2 D hDb hs hd
    have hc'e := heo.isTransitive _ hc hc'
    obtain rfl := (hTm (hew hc'e)).mp hZ
    exact ⟨d, hdD, hmono (heo.isTransitive _ hc'e) hew hdZ, (hgm d).mp hdg⟩

end TopologyByExample.Forcing.Unpredictable
