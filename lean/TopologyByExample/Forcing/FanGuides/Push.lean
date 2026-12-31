/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Joint
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.FanGuides.Fan

import TopologyByExample.Forcing.TestSystems.Names

/-!
# One step along the guide

Let `P` be a projection of `Q`, and let `a` be a condition of `P` such that generic sets which
contain `a` work for the submodel. Suppose that a table for `P` interprets a table for `Q` below a
condition `s` of the submodel, and that its values along the guide are covered. Then there is a
stronger condition of the submodel which meets a dense set along the guide, such that the table
joined with another table is again interpreted by a table for `P` with covered values.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open RandomGuess (Table Proj Has)
open PartitionPromise (Widths Guide)

variable {b v : ℕ → ZFSet.{u}} {A B D Δ E K N W Z a k s θ : ZFSet.{u}}

/-- Below `a` the values of the table `E` along the guide are covered. -/
def Free {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) (b v : ℕ → ZFSet.{u})
    (E a : ZFSet.{u}) : Prop :=
  ∀ w, P.Le w a → ∀ n X, ZFSet.pair w (ZFSet.pair (b n) X) ∈ E → X ⊆ v n

theorem Free.mono {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {a' : ZFSet.{u}}
    (h : Free P b v E a) (hle : P.Le a' a) : Free P b v E a' :=
  fun w hw ↦ h w (hw.trans hle)

/-- Finite unions of sets of the model belong to the model. -/
theorem exists_finite_union {V : Set ZFSet.{u}} [TransitiveModel V] {S : Set ZFSet.{u}}
    (hS : S.Finite) (f : ZFSet.{u} → ZFSet.{u}) (hf : ∀ s ∈ S, f s ∈ V) :
    ∃ U ∈ V, ∀ a, a ∈ U ↔ ∃ s ∈ S, a ∈ f s := by
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    exact ⟨∅, trans hω (zfNat_mem_omega 0), fun a ↦
      ⟨fun h ↦ (ZFSet.notMem_empty a h).elim, fun ⟨_, h, _⟩ ↦ h.elim⟩⟩
  | @insert s S _ _ ih =>
    obtain ⟨U, hU, h⟩ := ih fun s hs ↦ hf s (.inr hs)
    refine ⟨f s ∪ U, union_mem (hf s (.inl rfl)) hU, fun a ↦ ZFSet.mem_union.trans ⟨?_, ?_⟩⟩
    · rintro (h' | h')
      · exact ⟨s, .inl rfl, h'⟩
      · obtain ⟨t, ht, h'⟩ := (h a).mp h'
        exact ⟨t, .inr ht, h'⟩
    · rintro ⟨t, rfl | ht, h'⟩
      · exact .inl h'
      · exact .inr ((h a).mpr ⟨t, ht, h'⟩)

section Guide

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The pairs which are not covered form a set of the model. -/
theorem exists_bad (g : Guide V N A W b v) (hB : B ∈ V) : ∃ Bd ∈ V, ∀ t X,
    ZFSet.pair t X ∈ Bd ↔ X ∈ B ∧ ∃ n, t = b n ∧ ¬ X ⊆ v n := by
  obtain ⟨β, hβ, h1⟩ := g.path
  obtain ⟨γ, hγ, h2⟩ := g.sets
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpr {n x β : ZFSet.{u}} (hβ : β ∈ V) (h : ZFSet.pair n x ∈ β) : x ∈ V := by
    have h' := trans (trans hβ h) (ZFSet.mem_pair.mpr (.inr rfl))
    exact trans h' (ZFSet.mem_pair.mpr (.inr rfl))
  have hbV (n : ℕ) : b n ∈ V := hpr hβ ((h1 _ _).mpr ⟨n, rfl, rfl⟩)
  have hvV (n : ℕ) : v n ∈ V := hpr hγ ((h2 _ _).mpr ⟨n, rfl, rfl⟩)
  obtain ⟨R, hR, hRb⟩ := collection_of_definable (M := V) (a := ZFSet.omega)
    (P := fun n x ↦ ZFSet.pair n x ∈ β) (by zfdef) hω fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨b n, hbV n, (h1 _ _).mpr ⟨n, rfl, rfl⟩⟩
  refine ⟨ZFSet.pairSep (fun t X ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n t ∈ β ∧ ∃ Y ∈ V,
    ZFSet.pair n Y ∈ γ ∧ ¬ X ⊆ Y) R B, pairSep_mem (by zfdef) hR hB, fun t X ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨_, -, _, hX, he, n, -, h3, Y, -, h4, h5⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨m, rfl, rfl⟩ := (h1 _ _).mp h3
    obtain ⟨m', he, rfl⟩ := (h2 _ _).mp h4
    obtain rfl := zfNat_injective he
    exact ⟨hX, m, rfl, h5⟩
  · rintro ⟨hX, n, rfl, h⟩
    obtain ⟨x, hx, h3⟩ := hRb _ (zfNat_mem_omega n)
    obtain ⟨m, he, rfl⟩ := (h1 _ _).mp h3
    obtain rfl := zfNat_injective he
    exact ZFSet.mem_pairSep.mpr ⟨_, hx, X, hX, rfl, _, zfNat_mem_omega n, h3, v n, hvV n,
      (h2 _ _).mpr ⟨n, rfl, rfl⟩, h⟩

end Guide

section Generic

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {j : ZFSet.{u}}

/-- If the values given by a generic set are covered then a member of the generic set forces
this. -/
theorem exists_free (hW : Widths M.carrier A B K W) (g : Guide M.carrier N A W b v)
    (hE : Tab A B W P j E) (hEM : E ∈ M.carrier) (hG : IsGeneric P G)
    (h : ∀ w ∈ G, ∀ n X, ZFSet.pair w (ZFSet.pair (b n) X) ∈ E → X ⊆ v n) :
    ∃ w ∈ G, Free P b v E w := by
  obtain ⟨Bd, hBd, hb⟩ := exists_bad g hW.values
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨w, hw, h1, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ (∃ x ∈ Bd, ZFSet.pair w x ∈ E) ∨ ∀ w' ∈ P.P, P.Le w' w → ∀ x ∈ Bd,
      ZFSet.pair w' x ∉ E) (by zfdef [hle]) fun u hu _ ↦ by
        by_cases h : ∃ w' ∈ P.P, P.Le w' u ∧ ∃ x ∈ Bd, ZFSet.pair w' x ∈ E
        · obtain ⟨w', hw', h1, h2⟩ := h
          exact ⟨w', hw', h1, .inl h2⟩
        · exact ⟨u, hu, P.le_refl u hu, .inr fun w' hw' h1 x hx h2 ↦ h ⟨w', hw', h1, x, hx, h2⟩⟩
  refine ⟨w, hw, fun w' hw' n X hX ↦ ?_⟩
  rcases h1 with ⟨x, hx, h1⟩ | h1
  · obtain ⟨t, X', rfl⟩ : ∃ t X', x = ZFSet.pair t X' := by
      obtain ⟨-, h2⟩ := ZFSet.pair_mem_prod.mp (hE.sub h1)
      obtain ⟨t, -, X', -, he⟩ := ZFSet.mem_prod.mp h2
      exact ⟨t, X', he⟩
    obtain ⟨-, n, rfl, h2⟩ := (hb _ _).mp hx
    exact (h2 (h w hw n X' h1)).elim
  · by_contra hc
    exact h1 w' hw'.mem_left hw' _ ((hb _ _).mpr ⟨(hE.mem hX).2.2, n, rfl, hc⟩) hX

/-- Conditions of the submodel in the generic set below given ones have given properties. -/
theorem Works.exists_mem (h : Works P A B W N b v G) (hm : Model M.carrier θ N) (hPN : Has N P)
    (hS : finSeqs A ∈ N) (hG : IsGeneric P G) {Y : ZFSet.{u}} (hY : Y ∈ N)
    (hd : ∀ {w w'}, w ∈ Y → P.Le w' w → w' ∈ Y) (hw : ∃ w ∈ G, w ∈ Y) :
    ∃ w ∈ G, w ∈ N ∧ w ∈ Y := by
  have hP := hPN.carrier
  have hl := hPN.order
  have hne : ∃ a, a ∈ N := ⟨_, hS⟩
  obtain ⟨p, hp, hpG, d, hd', hpd⟩ := h.meets_dense hm hPN hS (X := ZFSet.sep (fun d ↦ d ∈ Y ∨
    ∀ d' ∈ P.P, ZFSet.pair d' d ∈ P.le → d' ∉ Y) P.P) (sep_mem_model hm hP (by bdef hne))
      fun r hr ↦ by
        by_cases h : ∃ d ∈ P.P, P.Le d r ∧ d ∈ Y
        · obtain ⟨d, hd, h1, h2⟩ := h
          exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, .inl h2⟩, h1⟩
        · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr fun d hd h1 h2 ↦ h ⟨d, hd, h1, h2⟩⟩, P.le_refl r hr⟩
  rcases (ZFSet.mem_sep.mp hd').2 with h1 | h1
  · exact ⟨p, hpG, hp, hd h1 hpd⟩
  · obtain ⟨w, hw, hwY⟩ := hw
    obtain ⟨w', hw', h2, h3⟩ := hG.directed hpG hw
    exact (h1 w' (hG.subset hw') (h2.trans hpd) (hd hwY h3)).elim

/-- **One step along the guide** in the extension by a generic set. -/
theorem push_generic (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hIn : InN N A B K W) (hP : Has N P) (hQ : Has N Q) (hk : k ∈ N) (ho : P.one ∈ N)
    (hpr : Proj P Q k) (g : Guide M.carrier N A W b v) {m : ℕ}
    (hEN : E ∈ N)
    (hD : Tab A B W Q (zfNat m) D) (hDN : D ∈ N) (hZ : Tab A B W Q (zfNat m) Z) (hZN : Z ∈ N)
    (hΔ : Δ ∈ N) (hΔd : ∀ r ∈ Q.P, ∀ t ∈ finSeqs A, ∃ r' ∈ Q.P, ∃ t' ∈ finSeqs A, Q.Le r' r ∧
      t ⊆ t' ∧ ZFSet.pair r' t' ∈ Δ)
    (hs : s ∈ Q.P) (hsN : s ∈ N) (hG : IsGeneric P G) {q : ZFSet.{u}} (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier P N q)
    (hm' : Model (M.extend P hG).carrier θ (genericSubmodel P N G))
    (hr : ∃ w ∈ G, Reads A B P Q k E D w s) (hw : Works P A B W N b v G)
    (hf : ∀ w ∈ G, ∀ n X, ZFSet.pair w (ZFSet.pair (b n) X) ∈ E → X ⊆ v n) (i : ℕ) :
    ∃ n ≥ i, ∃ r ∈ Q.P, r ∈ N ∧ Q.Le r s ∧ restrict r k ∈ G ∧ (∃ n', ZFSet.pair r (b n') ∈ Δ) ∧
      (∀ l < n, ∃ X ⊆ v l, ZFSet.pair r (ZFSet.pair (b l) X) ∈ D) ∧
      ∃ E' ∈ N, Tab A B W P (zfNat (m + 1)) E' ∧
        (∀ u ∈ finSeqs A, ∃ r' ∈ Q.P, Q.Le r' r ∧ restrict r' k ∈ G ∧
          Follows A B E' (joint A B Q.P D Z (b n)) G r' u) ∧
        ∀ w ∈ G, ∀ l X, ZFSet.pair w (ZFSet.pair (b l) X) ∈ E' → X ⊆ v l := by
  obtain ⟨Ω, hΩ, hsp⟩ := exists_spread hW hm hIn hP hQ hk ho hpr hEN hD hDN hZ hZN hΔ hΔd hs hsN
    hG hm' hr
  have g' := guide_of_works hW hm hpow hP ho hIn g hG hm' hw
  have hGm {x : ZFSet.{u}} : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hG.subset
  have hS := hIn.seqs
  have hB := hIn.values
  have hRm {r w : ZFSet.{u}} (h : ZFSet.pair r w ∈ RandomGuess.resSet P Q k) : w = restrict r k :=
    ((RandomGuess.mem_resSet hpr).mp h).2
  choose! ρ h1 h2 h3 h4 h5 h6 h7 h8 using hsp
  -- The values.
  have hval (t) (ht : t ∈ finSeqs A) (u) (hu : u ∈ finSeqs A) : ∃ X ∈ B,
      ZFSet.pair t (ZFSet.pair (ρ t) (ZFSet.pair u X)) ∈ Ω ∧
        ZFSet.pair (zfNat (m + 1)) (ZFSet.pair u X) ∈ W ∧ ∃ r' ∈ Q.P, Q.Le r' (ρ t) ∧
          restrict r' k ∈ G ∧ JoinAt B D Z t r' u X := by
    obtain ⟨r', hr', h9, ⟨w, hw, h10⟩, h11⟩ := h8 t ht u hu
    obtain ⟨X, hX, h12, h13⟩ := h11 u hu fun _ h ↦ h
    exact ⟨X, hX, h12, (mem_slice hW).mp ((Tab.joint hW hD hZ).small
      (mem_joint.mpr ⟨hr', hu, hX, h13⟩)), r', hr', h9, hRm h10 ▸ hGm.mp hw, h13⟩
  choose! e e1 e2 e3 e4 using hval
  have hΩe {t r u X : ZFSet.{u}} (ht : t ∈ finSeqs A) (hr : r ∈ Q.P) (hu : u ∈ finSeqs A)
      (hX : X ∈ B) (h : ZFSet.pair t (ZFSet.pair r (ZFSet.pair u X)) ∈ Ω) :
      r = ρ t ∧ X = e t u := by
    obtain rfl := h6 t ht r hr u hu X hX h
    exact ⟨rfl, h7 t ht u hu X hX _ (e1 t ht u hu) h (e2 t ht u hu)⟩
  -- The unions of the values.
  have up {x : ZFSet.{u}} (hx : x ∈ N) := RandomGuess.sub_extend hm ho hG.one_mem hG hx
  have b0 := up hIn.base
  have b1 := up hS
  have b2 := up hB
  have b3 := up hQ.carrier
  have b4 := up hIn.marks
  have b5 := Model.prod_mem hm' b1 b2
  have b6 := Model.prod_mem hm' b3 b5
  have b7 := up hΔ
  have hne : ∃ a, a ∈ genericSubmodel P N G := ⟨_, b1⟩
  let C := ZFSet.prod (finSeqs A) B
  let J := ZFSet.prod Q.P C
  let Φ := ZFSet.sep (fun z ↦ ∃ u ∈ finSeqs A, ∃ U ∈ B, z = ZFSet.pair u U ∧
    (∀ a ∈ U, ∃ t ∈ K, (∀ x ∈ t, x ∈ u) ∧ ∃ r ∈ Q.P, ∃ X ∈ B, Quad C J Ω t r u X ∧ a ∈ X) ∧
    ∀ t ∈ K, (∀ x ∈ t, x ∈ u) → ∀ r ∈ Q.P, ∀ X ∈ B, Quad C J Ω t r u X → ∀ a ∈ X, a ∈ U) C
  have hΦ : Φ ∈ genericSubmodel P N G := sep_mem_model hm' b5 (by unfold Quad; bdef hne)
  have hKS {t : ZFSet.{u}} (h : t ∈ K) : t ∈ finSeqs A := hW.marks_sub h
  have hΦm {u U : ZFSet.{u}} : ZFSet.pair u U ∈ Φ ↔ u ∈ finSeqs A ∧ U ∈ B ∧
      ∀ a, a ∈ U ↔ ∃ t ∈ K, t ⊆ u ∧ a ∈ e t u := by
    constructor
    · intro h
      obtain ⟨-, u', hu, U', hU, he, h9, h10⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hu, hU, fun a ↦ ⟨fun ha ↦ ?_, fun ⟨t, ht, htu, ha⟩ ↦ ?_⟩⟩
      · obtain ⟨t, ht, htu, r, hr, X, hX, h11, h12⟩ := h9 a ha
        obtain ⟨-, rfl⟩ := hΩe (hKS ht) hr hu hX ((quad_iff hr hu hX).mp h11)
        exact ⟨t, ht, fun x hx ↦ htu x hx, h12⟩
      · exact h10 t ht (fun x hx ↦ htu hx) _ (h1 t (hKS ht)) _ (e1 t (hKS ht) u hu)
          ((quad_iff (h1 t (hKS ht)) hu (e1 t (hKS ht) u hu)).mpr (e2 t (hKS ht) u hu)) a ha
    · rintro ⟨hu, hU, h9⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hU⟩, u, hu, U, hU, rfl, fun a ha ↦ ?_,
        fun t ht htu r hr X hX h a ha ↦ ?_⟩
      · obtain ⟨t, ht, htu, h10⟩ := (h9 a).mp ha
        exact ⟨t, ht, fun x hx ↦ htu hx, _, h1 t (hKS ht), _, e1 t (hKS ht) u hu,
          (quad_iff (h1 t (hKS ht)) hu (e1 t (hKS ht) u hu)).mpr (e2 t (hKS ht) u hu), h10⟩
      · obtain ⟨-, rfl⟩ := hΩe (hKS ht) hr hu hX ((quad_iff hr hu hX).mp h)
        exact (h9 a).mpr ⟨t, ht, fun x hx ↦ htu x hx, ha⟩
  have hBM := hW.values
  have hΦt (u) (hu : u ∈ finSeqs A) : ∃ U, ZFSet.pair u U ∈ Φ ∧
      ZFSet.pair (zfNat (m + 2)) (ZFSet.pair u U) ∈ W := by
    obtain ⟨U, hU, h9⟩ := exists_finite_union (V := M.carrier) (S := {t | t ∈ K ∧ t ⊆ u})
      ((finite_segments hu).subset fun t ht ↦ ⟨hKS ht.1, ht.2⟩) (fun t ↦ e t u)
      fun t ht ↦ trans hBM (e1 t (hKS ht.1) u hu)
    have h9 (a) : a ∈ U ↔ ∃ t ∈ K, t ⊆ u ∧ a ∈ e t u :=
      (h9 a).trans ⟨fun ⟨t, h, h'⟩ ↦ ⟨t, h.1, h.2, h'⟩, fun ⟨t, h, h', h''⟩ ↦ ⟨t, ⟨h, h'⟩, h''⟩⟩
    have h10 := hW.sum _ (zfNat_mem_omega (m + 1)) u hu U hU (fun t ↦ e t u)
      (fun t ht _ ↦ e3 t (hKS ht) u hu) h9
    obtain ⟨_, -, _, -, _, hUB, he⟩ := hW.sub _ h10
    obtain ⟨-, he₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact ⟨U, hΦm.mpr ⟨hu, hUB, h9⟩, h10⟩
  obtain ⟨m₀, hm₀⟩ := g'.covers Φ hΦ _ (zfNat_mem_omega (m + 2)) (fun u U U' h h' ↦ by
    obtain ⟨-, -, h⟩ := hΦm.mp h
    obtain ⟨-, -, h'⟩ := hΦm.mp h'
    exact ZFSet.ext fun a ↦ (h a).trans (h' a).symm) hΦt
  -- The place on the path.
  let m₁ := max m₀ i
  have b8 : zfNat.{u} m₁ ∈ genericSubmodel P N G := up (nat_in hm hS m₁)
  let Θ := ZFSet.sep (fun t' ↦ ∃ t ∈ K, (∀ x ∈ t, x ∈ t') ∧
    (∀ x ∈ zfNat.{u} m₁, ∃ a ∈ A, ZFSet.pair x a ∈ t) ∧
    ∃ r ∈ Q.P, ∃ X ∈ B, Quad C J Ω t r t X ∧ ZFSet.pair r t' ∈ Δ) (finSeqs A)
  have hΘ : Θ ∈ genericSubmodel P N G := sep_mem_model hm' b1 (by unfold Quad; bdef hne)
  obtain ⟨n', hn'⟩ := g'.generic Θ hΘ ZFSet.sep_subset fun u hu ↦ by
    obtain ⟨t, ht, htS, hut, hd⟩ := hW.dense u hu _ (zfNat_mem_omega m₁)
    obtain ⟨t', ht', h9, h10⟩ := h5 t htS
    have h11 := e1 t htS t htS
    refine ⟨t', ZFSet.mem_sep.mpr ⟨ht', t, ht, h9, fun x hx ↦ ?_, _, h1 t htS, _, h11,
      (quad_iff (h1 t htS) htS h11).mpr (e2 t htS t htS), h10⟩, fun x hx ↦ h9 x (hut hx)⟩
    obtain ⟨a, ha⟩ := mem_dom.mp (hd hx)
    obtain ⟨_, -, hf⟩ := mem_finSeqs.mp htS
    exact ⟨a, (ZFSet.pair_mem_prod.mp (hf.1 ha)).2, ha⟩
  obtain ⟨-, t, htK, htb, hlen, r, hr, X, hX, h9, h10⟩ := ZFSet.mem_sep.mp hn'
  have htS := hKS htK
  obtain ⟨rfl, -⟩ := hΩe htS hr htS hX ((quad_iff hr htS hX).mp h9)
  obtain ⟨n, -, rfl⟩ := eq_path g htS (n := n') fun x hx ↦ htb x hx
  have hn : m₁ ≤ n := by
    refine zfNat_subset_iff.mp fun x hx ↦ ?_
    obtain ⟨a, -, ha⟩ := hlen x hx
    exact g.length n ▸ mem_dom.mpr ⟨a, ha⟩
  -- The condition belongs to the submodel.
  have hbN := g.inN n
  have hrN : ρ (b n) ∈ N := by
    have h11 : ∃ r ∈ genericSubmodel P N G, r ∈ Q.P ∧ ∃ u ∈ finSeqs A, ∃ X ∈ B,
        Quad C J Ω (b n) r u X := by
      have b9 := up hbN
      obtain ⟨r, hr, h⟩ := hm'.pick (A := ZFSet.sep (fun r ↦ ∃ u ∈ finSeqs A, ∃ X ∈ B,
        Quad C J Ω (b n) r u X) Q.P) (sep_mem_model hm' b3 (by unfold Quad; bdef hne))
          ⟨_, ZFSet.mem_sep.mpr ⟨hr, _, htS, X, hX, h9⟩⟩
      exact ⟨r, hr, ZFSet.mem_sep.mp h⟩
    obtain ⟨r, hr', hr, u, hu, X, hX, h⟩ := h11
    obtain ⟨rfl, -⟩ := hΩe htS hr hu hX ((quad_iff hr hu hX).mp h)
    obtain ⟨τ, hτ, hτn, he⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hr'
    rw [← he]
    exact genericSubmodel_val_mem_ground M P hm.mem hm.regular hm.omega hpow hm.elem hP.carrier
      hP.order ho hQ.carrier hτ hτn hq hG hqG (he ▸ hr)
  -- The interpretation of the joined table.
  let ε := ZFSet.sep (fun z ↦ ∃ u ∈ finSeqs A, ∃ X ∈ B, z = ZFSet.pair u X ∧
    Quad C J Ω (b n) (ρ (b n)) u X) C
  have hε : ε ∈ genericSubmodel P N G := by
    have b9 := up hbN
    have b10 := up hrN
    exact sep_mem_model hm' b5 (by unfold Quad; bdef hne)
  have hεm {u X : ZFSet.{u}} : ZFSet.pair u X ∈ ε ↔ u ∈ finSeqs A ∧ X = e (b n) u := by
    constructor
    · intro h
      obtain ⟨-, u', hu, X', hX, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hu, (hΩe htS hr hu hX ((quad_iff hr hu hX).mp h)).2⟩
    · rintro ⟨hu, rfl⟩
      have h11 := e1 _ htS u hu
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, h11⟩, u, hu, _, h11, rfl,
        (quad_iff hr hu h11).mpr (e2 _ htS u hu)⟩
  have hεf : ZFSet.IsFunc (finSeqs A) B ε :=
    ⟨ZFSet.sep_subset, fun u hu ↦ ⟨_, hεm.mpr ⟨hu, rfl⟩, fun X h ↦ (hεm.mp h).2⟩⟩
  have hap {u : ZFSet.{u}} (hu : u ∈ finSeqs A) : apply ε u = e (b n) u :=
    apply_eq_of_mem (isFunction_of_isFunc hεf) (hεm.mpr ⟨hu, rfl⟩)
  obtain ⟨E', hE', hEt, hEv⟩ := RandomGuess.exists_table_of_name hm hpow hP ho hG hS hB
    (slice_in hm hIn (nat_in hm hS (m + 1))) hε hεf fun u hu ↦ by
      rw [hap hu]
      exact (mem_slice hW).mpr (e3 _ htS u hu)
  have hcov {l : ℕ} (hl : l < n) {X : ZFSet.{u}}
      (h : ZFSet.pair (ρ (b n)) (ZFSet.pair (b l) X) ∈ D) : X ⊆ v l := by
    obtain ⟨X', -, ⟨w, hw, h11⟩, h12⟩ := h4 _ htS _ (g.seq l) fun x hx ↦ g.mono hl.le hx
    obtain rfl := hD.unique h h12
    exact hf w (hGm.mp hw) l X h11
  refine ⟨n, (le_max_right _ _).trans hn, _, hr, hrN, h2 _ htS, ?_, ⟨n', h10⟩, fun l hl ↦ ?_, E',
    hE', hEt, fun u hu ↦ ?_, fun w hw l X hX ↦ ?_⟩
  · obtain ⟨w, hw, h11⟩ := h3 _ htS
    exact hRm h11 ▸ hGm.mp hw
  · obtain ⟨X, -, -, h12⟩ := h4 _ htS _ (g.seq l) fun x hx ↦ g.mono hl.le hx
    exact ⟨X, hcov hl h12, h12⟩
  · obtain ⟨r', hr', h11, ⟨w, hw, h12⟩, h13⟩ := h8 _ htS u hu
    refine ⟨r', hr', h11, hRm h12 ▸ hGm.mp hw, fun t ht htu ↦ ?_⟩
    obtain ⟨X, hX, h14, h15⟩ := h13 t ht fun x hx ↦ htu hx
    obtain ⟨-, rfl⟩ := hΩe htS hr ht hX h14
    exact ⟨_, hX, hap ht ▸ hEv t ht, mem_joint.mpr ⟨hr', ht, hX, h15⟩⟩
  · have hlS := g.seq l
    obtain ⟨w', hw', h11⟩ := hEv _ hlS
    obtain rfl := (val_unique hG hEt hw hX hw' h11).trans (hap hlS)
    by_cases hln : l < n
    · obtain ⟨r', hr', h12, -, h13⟩ := e4 _ htS _ hlS
      have h14 := h13.of_not fun h ↦ by
        have h := finSeqs_subset_dom_of_subset h
        rw [g.length, g.length] at h
        exact absurd (zfNat_subset_iff.mp h) (Nat.not_le.mpr hln)
      obtain ⟨X', -, ⟨w, hw, h15⟩, h16⟩ := h4 _ htS _ hlS fun x hx ↦ g.mono hln.le hx
      rw [hD.unique h14 (hD.down h12 h16)]
      exact hf w (hGm.mp hw) l X' h15
    · obtain ⟨U, hU, -⟩ := hΦt _ hlS
      have hnl := Nat.not_lt.mp hln
      have h12 := hm₀ l ((le_max_left _ _).trans (hn.trans hnl)) U hU
      exact fun a ha ↦ h12 (((hΦm.mp hU).2.2 a).mpr ⟨_, htK, g.mono hnl, ha⟩)

end Generic

end TopologyByExample.Forcing.FanIteration
