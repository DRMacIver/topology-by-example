/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Escape
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Escaping sequences at a successor stage

Suppose that the relation used at a stage has countably many colours, and that its conditions are
labelled by parameters so that compatibility with a condition extending `η` is an open
condition on the parameter among conditions with the colour of `η`. Then the next stage
keeps every escaping sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The function `j` codes two parameters by one, so that neighbourhoods of the code refine the
products of neighbourhoods. -/
structure IsJoin (d : EscapeData.{u}) (j : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc (ZFSet.prod d.Z d.Z) d.Z j
  refine : ∀ y z w, ZFSet.pair (ZFSet.pair y z) w ∈ j → ∀ O ∈ d.F, ∀ U ∈ d.F, Avoids O y →
    Avoids U z → ∃ V ∈ d.F, Avoids V w ∧
      ∀ y' z' w', ZFSet.pair (ZFSet.pair y' z') w' ∈ j → Avoids V w' → Avoids O y' ∧ Avoids U z'

/-- The colouring `c` and the labelling `e` witness that compatibility in `R` is an open condition
on labels, for conditions of one colour. -/
structure Linked (d : EscapeData.{u}) (R c e : ZFSet.{u}) : Prop where
  colour : ZFSet.IsFunc d.W ZFSet.omega c
  label : ZFSet.IsFunc d.W d.Z e
  compat : ∀ ζ ∈ d.W, ∀ η ∈ d.W, ZFSet.pair ζ η ∈ R → ∀ n ∈ ZFSet.omega, ZFSet.pair η n ∈ c →
    ∀ z ∈ d.Z, ZFSet.pair η z ∈ e → ∃ O ∈ d.F, Avoids O z ∧
      ∀ ξ ∈ d.W, ZFSet.pair ξ n ∈ c → ∀ z' ∈ d.Z, ZFSet.pair ξ z' ∈ e → Avoids O z' →
        ∃ ρ ∈ d.W, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ ξ ∈ R

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Adding the largest element as last coordinate gives a stronger condition. -/
theorem dom_insert_top (hβ : β ∈ aleph2In M.carrier) {q : ZFSet.{u}}
    (hq : q ∈ fsDomain M.carrier (insert β β)) (hd : β ∉ dom q) :
    (B.poset (B.index_succ hβ)).Le (insert (ZFSet.pair β ∅) q) q := by
  have hi := B.index_succ hβ
  have hqβ : q ∈ fsDomain M.carrier β := by
    refine (mem_fsDomain_iff_dom_subset (B.index_mem (B.index_lt hβ)) (B.index_mem hi)
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h).mpr ⟨hq, fun x hx ↦ ?_⟩
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    have := (ZFSet.pair_mem_prod.mp (((mem_fsDomain (B.index_mem hi)).mp hq).2.1 hy)).1
    rcases ZFSet.mem_insert_iff.mp this with rfl | h
    exacts [(hd hx).elim, h]
  have he : restrict q β = q := by
    ext z
    refine ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ ?_⟩
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp
      (((mem_fsDomain (B.index_mem (B.index_lt hβ))).mp hqβ).2.1 h)
    exact mem_restrict.mpr ⟨h, x, hx, y, rfl⟩
  refine insert_le hβ hqβ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0)) hq ?_
    fun _ h ↦ (hd h).elim
  rw [he]
  exact (B.poset (B.index_lt hβ)).le_refl q hqβ

/-- The order at a successor stage in terms of restrictions and last coordinates. -/
theorem le_of_restrict (hβ : β ∈ aleph2In M.carrier) {r p : ZFSet.{u}}
    (hr : r ∈ fsDomain M.carrier (insert β β)) (hp : p ∈ fsDomain M.carrier (insert β β))
    (hd : β ∈ dom r) (hle : (B.poset (B.index_lt hβ)).Le (restrict r β) (restrict p β))
    (h : B.Good β → β ∈ dom p → FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β)
      (apply B.f β) (restrict r β) (apply r β) (apply p β)) :
    (B.poset (B.index_succ hβ)).Le r p := by
  have hi := B.index_succ hβ
  obtain ⟨hζ, hrζ⟩ := dom_apply hi hr hd
  have he : insert (ZFSet.pair β (apply r β)) (restrict r β) = r := by
    ext z
    rw [ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | hz)
      exacts [hrζ, (mem_restrict.mp hz).1]
    · intro hz
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_fsDomain (B.index_mem hi)).mp hr).2.1 hz)
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact .inl (by rw [apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hr).2.2.1 hz])
      · exact .inr (mem_restrict.mpr ⟨hz, x, hx, y, rfl⟩)
  exact he ▸ insert_le hβ hle.mem_left hζ hp hle h

/-- Below every condition of a generic filter there is one with a last coordinate. -/
theorem exists_top (hβ : β ∈ aleph2In M.carrier) (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    {p : ZFSet.{u}} (hp : p ∈ G) :
    ∃ q ∈ G, β ∈ dom q ∧ (B.poset (B.index_succ hβ)).Le q p := by
  have hD : Definable1 M.carrier (fun q ↦ ∃ x ∈ aleph1In M.carrier, ZFSet.pair β x ∈ q) :=
    ((PureDelta0.bex 2 (PureDelta0.pair_mem 2 0 1)).toDefinable1 (M := M.carrier)
      [β, aleph1In M.carrier] (by simp [B.index_mem (B.index_lt hβ), aleph1In_mem])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, ⟨x, -, hx⟩, hqp⟩ := hG.meets_definable_denseBelow hp hD fun q hq _ ↦ by
    by_cases hd : β ∈ dom q
    · exact ⟨q, hq, (B.poset _).le_refl q hq, _, (dom_apply (B.index_succ hβ) hq hd).1,
        (dom_apply (B.index_succ hβ) hq hd).2⟩
    · have h := dom_insert_top (B := B) hβ hq hd
      exact ⟨_, h.mem_left, h, ∅, omega_subset_alephNatIn 1 (zfNat_mem_omega 0),
        ZFSet.mem_insert _ _⟩
  exact ⟨q, hq, mem_dom.mpr ⟨x, hx⟩, hqp⟩

end Book

/-- The failures to escape a name are forced, and the forcing relation is in the ground model. -/
theorem exists_bad_relation {M : CTM.{u}} {d : EscapeData.{u}} (hd : d.In M.carrier)
    (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) (hn : IsName P.P τ) :
    ∃ E ∈ M.carrier,
      (∀ p ξ y, ZFSet.pair p (ZFSet.pair ξ y) ∈ E ↔ p ∈ P.P ∧ ∀ G, IsGeneric P G → p ∈ G →
        d.Bad (val G τ) ξ y) ∧
      ∀ G, IsGeneric P G → ∀ ξ y, d.Bad (val G τ) ξ y →
        ∃ p ∈ G, ZFSet.pair p (ZFSet.pair ξ y) ∈ E := by
  have hT : PureFormula (fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦ ∃ ξ ∈ ρ 3, ∃ y ∈ ρ 6,
      ρ 0 = ZFSet.pair ξ y ∧ ξ ∈ ρ 3 ∧ y ∈ ρ 6 ∧
      (∀ s ∈ ρ 8, ∃ t ∈ ρ 8, s ⊆ t ∧ ∃ O ∈ ρ 7, Avoids O y ∧ ZFSet.pair t O ∈ ρ 2) ∧
      ∃ x ∈ ρ 5, ZFSet.pair ξ x ∈ ρ 4 ∧
        ∀ t ∈ ρ 8, ∀ O ∈ ρ 7, ZFSet.pair t O ∈ ρ 2 → t ⊆ x → ¬ Avoids O y) :=
    (PureDelta0.bex 3 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bad 4 1 0 5)))).toPureFormula
  obtain ⟨E, hE, hf, ht⟩ := exists_forcing_relation M P (names := [τ]) (consts := d.params) hT
    (prod_mem hd.W hd.Z) (by simpa using ⟨hτ, hn⟩) hd.params_mem
  have hiff (G : Set ZFSet.{u}) (ξ y : ZFSet.{u}) : (∃ ξ' ∈ d.W, ∃ y' ∈ d.Z,
      ZFSet.pair ξ y = ZFSet.pair ξ' y' ∧ d.Bad (val G τ) ξ' y') ↔ d.Bad (val G τ) ξ y := by
    constructor
    · rintro ⟨ξ', -, y', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ξ, h.1, y, h.2.1, rfl, h⟩
  refine ⟨E, hE, fun p ξ y ↦ ⟨fun h ↦ ?_, fun ⟨hp, h⟩ ↦ ?_⟩, fun G hG ξ y h ↦ ?_⟩
  · obtain ⟨hp, -, h⟩ := (hf p _).mp h
    exact ⟨hp, fun G hG hpG ↦ (hiff G ξ y).mp (h G hG hpG)⟩
  · obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have hb := h G hG hpG
    exact (hf p _).mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hb.1, hb.2.1⟩, fun G hG hpG ↦
      (hiff G ξ y).mpr (h G hG hpG)⟩
  · exact (ht G hG _ (ZFSet.pair_mem_prod.mpr ⟨h.1, h.2.1⟩)).mp ((hiff G ξ y).mpr h)

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The parameter `w` codes the label of the last coordinate and a parameter `y` for which some
condition with restriction in `K` and last colour `n` is related to `(ξ, y)` by `E`. -/
private def Hit (P W Z β c e ZZ j WZ E K n ξ w : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, ∃ ζ ∈ W, ∃ y ∈ Z, ∃ v ∈ Z, ZFSet.pair β ζ ∈ p ∧ ZFSet.pair ζ n ∈ c ∧
    ZFSet.pair ζ v ∈ e ∧ (∃ a ∈ ZZ, a = ZFSet.pair y v ∧ ZFSet.pair a w ∈ j) ∧
    (∃ a ∈ WZ, a = ZFSet.pair ξ y ∧ ZFSet.pair p a ∈ E) ∧
    ∃ r ∈ K, r ⊆ p ∧ ∀ z ∈ p, z ∈ r ∨ ∃ ζ' ∈ W, z = ZFSet.pair β ζ'

private theorem pureDelta0_hit (n ξ w k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Hit (ρ k) (ρ (k + 1)) (ρ (k + 2)) (ρ (k + 3)) (ρ (k + 4)) (ρ (k + 5)) (ρ (k + 6)) (ρ (k + 7))
      (ρ (k + 8)) (ρ (k + 9)) (ρ (k + 10)) (ρ n) (ρ ξ) (ρ w)) :=
  PureDelta0.bex k (PureDelta0.bex (k + 2) (PureDelta0.bex (k + 4) (PureDelta0.bex (k + 5)
    ((PureDelta0.pair_mem (k + 7) 2 3).and ((PureDelta0.pair_mem 2 (n + 4) (k + 8)).and
      ((PureDelta0.pair_mem 2 0 (k + 9)).and
        ((PureDelta0.bex (k + 10) ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 0 (w + 5) (k + 12)))).and
        ((PureDelta0.bex (k + 12) ((PureDelta0.isPair (ξ + 5) 2 0).and
          (PureDelta0.pair_mem 4 0 (k + 14)))).and
        (PureDelta0.bex (k + 14) ((PureDelta0.subset 0 4).and
          (PureDelta0.ball 4 ((PureDelta0.mem 0 1).or
            (PureDelta0.bex (k + 7) (PureDelta0.isPair (k + 10) 0 1))))))))))))))

/-- A condition of the next stage with a last coordinate consists of its restriction and that
coordinate. -/
theorem restrict_eq_iff (B : Book M) (hβ : β ∈ aleph2In M.carrier) {p r : ZFSet.{u}}
    (hp : p ∈ fsDomain M.carrier (insert β β)) (hr : r ∈ fsDomain M.carrier β) :
    restrict p β = r ↔ r ⊆ p ∧ ∀ z ∈ p, z ∈ r ∨ ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ := by
  have hps := ((mem_fsDomain (B.index_mem (B.index_succ hβ))).mp hp).2.1
  have hrs := ((mem_fsDomain (B.index_mem (B.index_lt hβ))).mp hr).2.1
  constructor
  · rintro rfl
    refine ⟨fun z hz ↦ (mem_restrict.mp hz).1, fun z hz ↦ ?_⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hps hz)
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [.inr ⟨y, hy, rfl⟩, .inl (mem_restrict.mpr ⟨hz, x, hx, y, rfl⟩)]
  · rintro ⟨hrp, h⟩
    ext z
    constructor
    · intro hz
      obtain ⟨hzp, x, hx, y, rfl⟩ := mem_restrict.mp hz
      refine (h _ hzp).resolve_right ?_
      rintro ⟨ζ, -, he⟩
      exact ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp he).1 ▸ hx)
    · intro hz
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hrs hz)
      exact mem_restrict.mpr ⟨hrp hz, x, hx, y, rfl⟩

/-- A stage with a linked relation keeps every escaping sequence. -/
theorem escapes_succ {d : EscapeData.{u}} (hd : d.In M.carrier) (hW : d.W = aleph1In M.carrier)
    {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j) (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) (hgood : B.Good β)
    {c e : ZFSet.{u}} (hc : c ∈ (M.extend _ hK).carrier) (he : e ∈ (M.extend _ hK).carrier)
    (hL : Linked d (B.rel hβ (B.res G β)) c e) (hE : d.Escapes (M.extend _ hK).carrier) :
    d.Escapes (M.extend _ hG).carrier := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hdN := hd.mono hMN
  have hWN : d.W = aleph1In (M.extend _ hK).carrier :=
    hW.trans (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func β hil) hK).symm
  rintro C ⟨τ, hτ, hn, rfl⟩
  obtain ⟨E, hE', hEf, hEt⟩ := exists_bad_relation hd (B.poset hi) hτ hn
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hil) (B.res G β) := ⟨_, rfl⟩
  have hgN : g ∈ (M.extend _ hK).carrier := hg ▸ genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm (r : ZFSet.{u}) : r ∈ g ↔ r ∈ B.res G β := hg ▸ mem_genericSet hK.subset
  let l := [fsDomain M.carrier (insert β β), d.W, d.Z, β, c, e, ZFSet.prod d.Z d.Z, j,
    ZFSet.prod d.W d.Z, E, g]
  have hl : ∀ x ∈ l, x ∈ (M.extend _ hK).carrier := by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hMN (B.poset hi).P_mem, hdN.W, hdN.Z, hMN (B.index_mem hil), hc, he,
      prod_mem hdN.Z hdN.Z, hMN hj, prod_mem hdN.W hdN.Z, hMN hE', hgN⟩
  let H (n ξ w : ZFSet.{u}) := Hit (fsDomain M.carrier (insert β β)) d.W d.Z β c e
    (ZFSet.prod d.Z d.Z) j (ZFSet.prod d.W d.Z) E g n ξ w
  have hH (n ξ w : ZFSet.{u}) : H n ξ w ↔ ∃ p, β ∈ dom p ∧ restrict p β ∈ B.res G β ∧
      ∃ y v, ZFSet.pair p (ZFSet.pair ξ y) ∈ E ∧ ZFSet.pair (apply p β) n ∈ c ∧
        ZFSet.pair (apply p β) v ∈ e ∧ ZFSet.pair (ZFSet.pair y v) w ∈ j := by
    constructor
    · rintro ⟨p, hp, ζ, hζ, y, hy, v, hv, hpζ, hcn, hev, ⟨_, -, rfl, hw⟩, ⟨_, -, rfl, hpE⟩, r, hr,
        hrp, hall⟩
      have ha := apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hp).2.2.1 hpζ
      rw [hgm] at hr
      rw [hW] at hall
      refine ⟨p, mem_dom.mpr ⟨ζ, hpζ⟩, (restrict_eq_iff B hβ hp hr.2).mpr ⟨hrp, hall⟩ ▸ hr, y, v,
        hpE, ha ▸ hcn, ha ▸ hev, hw⟩
    · rintro ⟨p, hpd, hpK, y, v, hpE, hcn, hev, hw⟩
      have hp := ((hEf p ξ y).mp hpE).1
      obtain ⟨hζ, hpζ⟩ := dom_apply hi hp hpd
      have hyv := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).1
      obtain ⟨K', hK', hpK', -⟩ := exists_extend hi hil hs hK hp hpK
      have hb := ((hEf p ξ y).mp hpE).2 K' hK' hpK'
      refine ⟨p, hp, apply p β, hW ▸ hζ, y, hyv.1, v, hyv.2, hpζ, hcn, hev,
        ⟨_, ZFSet.pair_mem_prod.mpr hyv, rfl, hw⟩,
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb.1, hb.2.1⟩, rfl, hpE⟩, _, (hgm _).mpr hpK, ?_⟩
      rw [hW]
      exact (restrict_eq_iff B hβ hp hpK.2).mp rfl
  by_cases hbdd : ∀ n ∈ ZFSet.omega, ∃ b ∈ d.W, ∀ ξ ∈ d.W, ∀ w ∈ d.Z, H n ξ w → b ∉ ξ
  · -- Every colour gives a bounded set of indices.
    have hR : Definable2 (M.extend _ hK).carrier
        (fun n b ↦ ∀ ξ ∈ d.W, ∀ w ∈ d.Z, H n ξ w → b ∉ ξ) :=
      (((PureDelta0.ball 3 (PureDelta0.ball 5 ((pureDelta0_hit 2 1 0 4).imp
        (PureDelta0.mem 3 1).not))).toDefinable2 l hl)).of_iff fun _ _ ↦ Iff.rfl
    rw [hWN] at hbdd
    obtain ⟨α, hα, hαb⟩ := exists_countable_bound omega_mem isCountableIn_omega hR
      (by rw [← hWN] at hbdd ⊢; exact hbdd)
    rw [← hWN] at hα
    refine ⟨α, hα, fun ξ y hb hαξ ↦ ?_⟩
    obtain ⟨p, hpG, hpE⟩ := hEt G hG ξ y hb
    obtain ⟨q, hqG, hqd, hqp⟩ := exists_top hβ hG hpG
    have hqE : ZFSet.pair q (ZFSet.pair ξ y) ∈ E := (hEf q ξ y).mpr ⟨hG.subset hqG, fun G' hG' hq ↦
      ((hEf p ξ y).mp hpE).2 G' hG' (hG'.upward hq (hG.subset hpG) hqp)⟩
    have hζ := (dom_apply hi (hG.subset hqG) hqd).1
    rw [← hW] at hζ
    obtain ⟨n, hn, -⟩ := hL.colour.2 _ hζ
    obtain ⟨v, hv, -⟩ := hL.label.2 _ hζ
    have hvZ := (ZFSet.pair_mem_prod.mp (hL.label.1 hv)).2
    obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr ⟨hb.2.1, hvZ⟩)
    obtain ⟨γ, hγ, hγb⟩ := hαb n (ZFSet.pair_mem_prod.mp (hL.colour.1 hn)).2
    refine hγb ξ hb.1 w (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2 ((hH n ξ w).mpr
      ⟨q, hqd, restrict_mem_res hi hil hs hG hqG, y, v, hqE, hn, hv, hw⟩) ?_
    exact ((hW ▸ isOrdinal_aleph1In).mem hb.1).isTransitive _ hαξ hγ
  · push Not at hbdd
    obtain ⟨n, hnω, hub⟩ := hbdd
    have hR : Definable2 (M.extend _ hK).carrier (H n) :=
      ((pureDelta0_hit 2 0 1 3).toDefinable2 (n :: l) fun x hx ↦ by
        rcases List.mem_cons.mp hx with rfl | hx
        exacts [trans omega_mem hnω, hl x hx]).of_iff fun _ _ ↦ Iff.rfl
    have hYm (ξ w : ZFSet.{u}) : ZFSet.pair ξ w ∈ ZFSet.pairSep (H n) d.W d.Z ↔
        ξ ∈ d.W ∧ w ∈ d.Z ∧ H n ξ w := by
      rw [ZFSet.mem_pairSep]
      exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, w, hb, rfl, h⟩⟩
    obtain ⟨η, w, hηw, s, hsS, hdense⟩ := hE.exists_dense hdN (pairSep_mem hR hdN.W hdN.Z)
      (fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
      fun b hb ↦ by
        obtain ⟨ξ, hξ, w, hw, h, hbξ⟩ := hub b hb
        exact ⟨ξ, w, (hYm ξ w).mpr ⟨hξ, hw, h⟩, hbξ⟩
    -- Extend the filter by a condition giving `(η, w)` and look for a neighbourhood there.
    obtain ⟨p, hpd, hpK, y, v, hpE, hpn, hpv, hw⟩ := (hH n η w).mp ((hYm η w).mp hηw).2.2
    have hp := ((hEf p η y).mp hpE).1
    obtain ⟨G₁, hG₁, hpG₁, hG₁K⟩ := exists_extend hi hil hs hK hp hpK
    obtain ⟨t, ht, hst, O, hO, hOy, htO⟩ := (((hEf p η y).mp hpE).2 G₁ hG₁ hpG₁).2.2.1 s hsS
    obtain ⟨F, hF, hFf, hFt⟩ := exists_forcing_relation M (B.poset hi) (names := [τ]) (consts := [])
      (PureDelta0.mem 0 2).toPureFormula (prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F)
      (by simpa using ⟨hτ, hn⟩) (by simp)
    have htOp := ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩
    obtain ⟨q₀, hq₀G, hq₀⟩ := (hFt G₁ hG₁ _ htOp).mp htO
    obtain ⟨q, hqG, hqq₀, hqp⟩ := hG₁.directed hq₀G hpG₁
    have hqd : β ∈ dom q := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp
      hqp).2.2.1 hpd
    have hqD := hG₁.subset hqG
    have hqK : restrict q β ∈ B.res G β := hG₁K ▸ restrict_mem_res hi hil hs hG₁ hqG
    have hrel := rel_of_le hβ hgood hK hqp hpd hqK
    obtain ⟨U, hU, hUv, hcomp⟩ := hL.compat _ (hW ▸ (dom_apply hi hqD hqd).1) _
      (hW ▸ (dom_apply hi hp hpd).1) hrel n hnω hpn v
      (ZFSet.pair_mem_prod.mp (hL.label.1 hpv)).2 hpv
    obtain ⟨V, hV, hVw, hVr⟩ := hJ.refine y v w hw O hO U hU hOy hUv
    obtain ⟨ξ, x, w', hξw, hξx, htx, hVw'⟩ := hdense V hV hVw t ht hst
    obtain ⟨p', hp'd, hp'K, y', v', hp'E, hp'n, hp'v, hw'⟩ := (hH n ξ w').mp ((hYm ξ w').mp hξw).2.2
    obtain ⟨hOy', hUv'⟩ := hVr y' v' w' hw' hVw'
    have hp' := ((hEf p' ξ y').mp hp'E).1
    obtain ⟨ρ, hρ, hρq, hρp'⟩ := hcomp _ (hW ▸ (dom_apply hi hp' hp'd).1) hp'n v'
      (ZFSet.pair_mem_prod.mp (hL.label.1 hp'v)).2 hp'v hUv'
    -- Amalgamate the two conditions.
    obtain ⟨u₁, hu₁, hf₁⟩ := exists_forces_rel hβ hK hρq
    obtain ⟨u₂, hu₂, hf₂⟩ := exists_forces_rel hβ hK hρp'
    obtain ⟨u₃, hu₃, h31, h32⟩ := hK.directed hu₁ hu₂
    obtain ⟨u₄, hu₄, h4q, h4p⟩ := hK.directed hqK hp'K
    obtain ⟨u, hu, hu3, hu4⟩ := hK.directed hu₃ hu₄
    have hT : ∀ a b c, (B.poset hil).Le a b → (B.poset hil).Le b c → (B.poset hil).Le a c :=
      fun _ _ _ h h' ↦ (B.poset hil).le_trans h h'
    have hr₁ := insert_le hβ (hK.subset hu) (hW ▸ hρ) hqD (hT _ _ _ hu4 h4q) fun _ _ ↦
      fsNameMem_of_le hT (hT _ _ _ hu3 h31) hf₁
    have hr₂ := insert_le hβ (hK.subset hu) (hW ▸ hρ) hp' (hT _ _ _ hu4 h4p) fun _ _ ↦
      fsNameMem_of_le hT (hT _ _ _ hu3 h32) hf₂
    obtain ⟨G₂, hG₂, hrG₂⟩ := exists_generic M _ hr₁.mem_left
    obtain ⟨-, -, -, x', -, hx', hmiss⟩ := ((hEf p' ξ y').mp hp'E).2 G₂ hG₂
      (hG₂.upward hrG₂ hp' hr₂)
    obtain rfl := (isFunction_of_isFunc hd.func).2 _ _ _ hξx hx'
    exact (hmiss t ht O hO (((hFf q₀ _).mp hq₀).2.2 G₂ hG₂ (hG₂.upward
      (hG₂.upward hrG₂ hqD hr₁) (hG₁.subset hq₀G) hqq₀)) htx hOy').elim

end Book

end TopologyByExample.Forcing
