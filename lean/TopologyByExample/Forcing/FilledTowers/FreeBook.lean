/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Book
public import TopologyByExample.Forcing.FilledTowers.Meaning
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth
import all TopologyByExample.Forcing.FilledTowers.Exists
import TopologyByExample.Forcing.FilledTowers.GuessBook

/-!
# Tower forcings together with a default property and guessed names

There is a finite support iteration of length `ω₂` which uses tower forcings at the stages in `D.T`.
At each other stage it uses a name proposed by a given set of pairs, if one of these names satisfies
a given definable condition, and otherwise a relation with a given first-order property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting Tower

variable {D : Code.{u}} {N : CTM.{u}}

/-- One first-order property with a parameter in the ground model describes the orders of the tower
forcings at all stages, and there are relations with this property. -/
private theorem exists_order_property (ok : D.Ok N.carrier) : ∃ c ∈ N.carrier, ∀ (B : Book N)
    (α : ZFSet.{u}) (hα : α ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K),
      (∀ R, OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
        (aleph1In N.carrier) (ZFSet.pair α c) ↔ ∀ a ∈ aleph1In N.carrier,
          ∀ b ∈ aleph1In N.carrier, ZFSet.pair a b ∈ R ↔ Rel D K α a b) ∧
      ∃ R ∈ (N.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) ∧
        OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In N.carrier) (ZFSet.pair α c) := by
  have hpr {β a : ZFSet.{u}} (hβ : β ∈ aleph2In N.carrier) (ha : a ∈ aleph1In N.carrier) :
      ∀ x ∈ D.pr β a, ∃ ζ ν, x = ZFSet.pair ζ ν := fun x hx ↦
    let ⟨ζ, _, ν, h, _⟩ := ok.name _ (ok.prom β hβ a ha).1 x hx
    ⟨ζ, ν, h⟩
  have hnice : (∅ : ZFSet.{u}) ∈ N.carrier := empty_mem _
  obtain ⟨P, hP, hPn⟩ : ∃ Q ∈ N.carrier, ∀ B : Book N,
      ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
    by_cases h : Nonempty (Book N)
    · obtain ⟨Q, hQ, h'⟩ := exists_normal_set ok h.some
      exact ⟨Q, hQ, fun _ ↦ h'⟩
    · exact ⟨∅, hnice, fun B ↦ (h ⟨B⟩).elim⟩
  let c := ZFSet.pair D.S (ZFSet.pair D.E (ZFSet.pair P (ZFSet.pair ZFSet.omega D.T)))
  have hc : c ∈ N.carrier :=
    pair_mem ok.S_mem (pair_mem ok.E_mem (pair_mem hP (pair_mem omega_mem ok.T_mem)))
  have key (B : Book N) (α : ZFSet.{u}) (hα : α ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :
      OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
        (aleph1In N.carrier) (ZFSet.pair α c) ↔ ∀ a ∈ aleph1In N.carrier,
          ∀ b ∈ aleph1In N.carrier, ZFSet.pair a b ∈ R ↔ Rel D K α a b := by
    have h := holds ok (B.index_lt hα) hK (hPn B) fun x ↦ mem_genericSet hK.subset
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    constructor
    · rintro ⟨β, -, S, -, E, -, Q, -, o, -, W, -, x, -, y, -, z, -, v, -,
        ⟨h1, h2, h3, h4, h6⟩, h5⟩ a ha b hb
      subst h6 h4 h3 h2
      simp only [c, ZFSet.pair_inj] at h1
      obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := h1
      exact (h5 a ha b hb).trans (relF_iff h (hpr hα ha) (hpr hα hb))
    · intro h'
      refine ⟨α, hs (trans aleph2In_mem hα), D.S, hs ok.S_mem, D.E, hs ok.E_mem, P, hs hP,
        ZFSet.omega, hs omega_mem, D.T, hs ok.T_mem, c, hs hc, _,
        hs (pair_mem ok.E_mem (pair_mem hP (pair_mem omega_mem ok.T_mem))), _,
        hs (pair_mem hP (pair_mem omega_mem ok.T_mem)), _, hs (pair_mem omega_mem ok.T_mem),
        ⟨rfl, rfl, rfl, rfl, rfl⟩, fun a ha b hb ↦ ?_⟩
      exact (h' a ha b hb).trans (relF_iff h (hpr hα ha) (hpr hα hb)).symm
  refine ⟨c, hc, fun B α hα K hK ↦ ⟨key B α hα K hK, ?_⟩⟩
  have h := holds ok (B.index_lt hα) hK (hPn B) fun x ↦ mem_genericSet hK.subset
  have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (N.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hO : aleph1In N.carrier ∈ (N.extend _ hK).carrier := hs aleph1In_mem
  have hf := (relF_def.{u}.reindex fun | 0 => 1 | 1 => 0 | n + 2 => n + 3).and
    (PureDelta0.isPair 1 0 2).toPureFormula
  have hd := PureFormula.toDefinable1 (M := (N.extend _ hK).carrier) hf.ex.ex
    [genericSet (B.poset (B.index_lt hα)) K, P, D.S, D.E, ZFSet.omega, D.T, α] (by
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨hG, hs hP, hs ok.S_mem, hs ok.E_mem, hs omega_mem, hs ok.T_mem,
        hs (trans aleph2In_mem hα)⟩)
  refine ⟨_, sep_mem_of_definable hd (prod_mem hO hO), ZFSet.sep_subset, ?_⟩
  refine (key B α hα K hK _).mpr fun a ha b hb ↦ ?_
  refine ZFSet.mem_sep.trans ?_
  rw [ZFSet.pair_mem_prod, and_iff_right ⟨ha, hb⟩]
  constructor
  · rintro ⟨a', ha', b', hb', h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact (relF_iff h (hpr hα ha) (hpr hα hb)).mp h1
  · intro h1
    exact ⟨a, trans hO ha, b, trans hO hb, (relF_iff h (hpr hα ha) (hpr hα hb)).mpr h1, rfl⟩

/-- The property of all stages: the order of the tower forcing at the stages in the set `τ`, and
the property `Ψ` at the other stages. The last variable is made of the stage and the parameters. -/
private def Mixed (Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ T, ∃ τ ∈ T, ∃ c ∈ T, ∃ p ∈ T, ∃ y ∈ T, ∃ z ∈ T, ∃ w ∈ T,
    (ρ 3 = ZFSet.pair α z ∧ z = ZFSet.pair τ y ∧ y = ZFSet.pair c p ∧ w = ZFSet.pair α c) ∧
    (α ∈ τ → OrderF T (ρ 0) (ρ 1) (ρ 2) w) ∧ (α ∉ τ → Ψ T (FSBook.env (ρ 0) (ρ 2) p))

private theorem mixed_def {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) :
    PureFormula (Mixed Ψ) := by
  have h1 := orderF_def.{u}.reindex fun | 0 => 7 | 1 => 8 | 2 => 9 | _ => 0
  have h2 := hΨ.reindex fun | 0 => 7 | 1 => 9 | _ => 3
  have h := ((PureDelta0.isPair 6 1 10).toPureFormula.and
    ((PureDelta0.isPair 5 2 1).toPureFormula.and
      ((PureDelta0.isPair 4 3 2).toPureFormula.and (PureDelta0.isPair 6 4 0).toPureFormula))).and
      (((PureDelta0.mem 6 5).toPureFormula.imp h1).and
        ((PureDelta0.mem 6 5).toPureFormula.not.imp h2))
  refine h.ex.ex.ex.ex.ex.ex.ex.of_iff fun T _ ρ _ ↦ ?_
  have he (R O p : ZFSet.{u}) (f : ℕ → ZFSet.{u}) (h0 : f 7 = R) (h1 : f 9 = O) (h2 : f 3 = p) :
      f ∘ (fun | 0 => 7 | 1 => 9 | _ => 3 : ℕ → ℕ) = FSBook.env R O p := by
    funext i
    match i with
    | 0 => exact h0
    | 1 => exact h1
    | _ + 2 => exact h2
  constructor
  · rintro ⟨α, hα, τ, hτ, c, hc, p, hp, y, hy, z, hz, w, hw, h, h1, h2⟩
    refine ⟨α, hα, τ, hτ, c, hc, p, hp, y, hy, z, hz, w, hw, h, h1, fun hn ↦ ?_⟩
    have := h2 hn
    rwa [he (ρ 0) (ρ 2) p _ rfl rfl rfl] at this
  · rintro ⟨α, hα, τ, hτ, c, hc, p, hp, y, hy, z, hz, w, hw, h, h1, h2⟩
    refine ⟨α, hα, τ, hτ, c, hc, p, hp, y, hy, z, hz, w, hw, h, h1, fun hn ↦ ?_⟩
    rw [he (ρ 0) (ρ 2) p _ rfl rfl rfl]
    exact h2 hn

private theorem mixed_iff {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {T : Set ZFSet.{u}}
    [TransitiveModel T] {R G O α τ c p : ZFSet.{u}} (hα : α ∈ T) (hτ : τ ∈ T) (hc : c ∈ T)
    (hp : p ∈ T) :
    Mixed Ψ T (stageEnv R G O (ZFSet.pair α (ZFSet.pair τ (ZFSet.pair c p)))) ↔
      (α ∈ τ → OrderF T R G O (ZFSet.pair α c)) ∧ (α ∉ τ → Ψ T (FSBook.env R O p)) := by
  constructor
  · rintro ⟨α', -, τ', -, c', -, p', -, y, -, z, -, w, -, ⟨h, rfl, rfl, rfl⟩, h1, h2⟩
    change ZFSet.pair α _ = _ at h
    simp only [ZFSet.pair_inj] at h
    obtain ⟨rfl, rfl, rfl, rfl⟩ := h
    exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨α, hα, τ, hτ, c, hc, p, hp, _, pair_mem hc hp, _, pair_mem hτ (pair_mem hc hp), _,
      pair_mem hα hc, ⟨rfl, rfl, rfl, rfl⟩, h1, h2⟩

/-- Some finite support iteration uses the tower forcings at the stages in `D.T`. At each other
stage it uses a name proposed by `raw` which satisfies the definable condition `A`, if there is one,
and otherwise a relation with the property `Ψ`. -/
theorem exists_free_book (ok : D.Ok N.carrier) {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΨ : PureFormula Ψ) {p raw : ZFSet.{u}} (hp : p ∈ N.carrier) (hr : raw ∈ N.carrier)
    (hrT : ∀ α F, ZFSet.pair α F ∈ raw → α ∉ D.T)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 N.carrier fun α l F ↦
      α ∈ aleph2In N.carrier ∧ F ∈ fsNicePreorders N.carrier ∧ A α l F)
    (hex : ∀ (B : Book N) (α : ZFSet.{u}) (hα : α ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (N.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) ∧
        Ψ (N.extend _ hK).carrier (FSBook.env R (aleph1In N.carrier) p)) :
    ∃ B : Book N, IsTower D B ∧ ∀ α, ∀ hα : α ∈ aleph2In N.carrier, α ∉ D.T →
      (ZFSet.pair α (apply B.f α) ∈ raw ∧ A α (fsIterLe N.carrier B.f α) (apply B.f α)) ∨
      (∀ F ∈ fsNicePreorders N.carrier, ZFSet.pair α F ∈ raw →
          ¬ A α (fsIterLe N.carrier B.f α) F) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K),
          Ψ (N.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In N.carrier) p) := by
  obtain ⟨c, hc, h⟩ := exists_order_property ok
  have hiff {B : Book N} {α : ZFSet.{u}} (hα : α ∈ aleph2In N.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    mixed_iff (Ψ := Ψ) (R := R) (G := genericSet (B.poset (B.index_lt hα)) K)
      (O := aleph1In N.carrier) (hs (trans aleph2In_mem hα)) (hs ok.T_mem) (hs hc) (hs hp)
  obtain ⟨B, hB⟩ := exists_guess_book N (mixed_def hΨ) (pair_mem ok.T_mem (pair_mem hc hp)) hr hA
    fun B α hα K hK ↦ by
      by_cases hT : α ∈ D.T
      · obtain ⟨R, hR, hRs, h'⟩ := (h B α hα K hK).2
        exact ⟨R, hR, hRs, (hiff hα hK R).mpr ⟨fun _ ↦ h', fun hn ↦ (hn hT).elim⟩⟩
      · obtain ⟨R, hR, hRs, h'⟩ := hex B α hα K hK
        exact ⟨R, hR, hRs, (hiff hα hK R).mpr ⟨fun h ↦ (hT h).elim, fun _ ↦ h'⟩⟩
  refine ⟨B, fun α hT hα K hK ↦ ?_, fun α hα hT ↦ ?_⟩
  · have h' := ((hB α hα).resolve_left fun h ↦ hrT _ _ h.1 hT).2 K hK
    exact ((h B α hα K hK).1 _).mp (((hiff hα hK _).mp h').1 hT)
  · exact (hB α hα).imp_right fun h ↦ ⟨h.1, fun K hK ↦ ((hiff hα hK _).mp (h.2 K hK)).2 hT⟩

end TopologyByExample.Forcing.MixedTower
