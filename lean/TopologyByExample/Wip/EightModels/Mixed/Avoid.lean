/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Poset
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import all TopologyByExample.Forcing.TreePoset.Main

/-!
# Meeting a dense set of pairs while keeping finitely many branches free

Let `K` be a countable elementary submodel of height `δ`, let `h` be a generic filter over `K` for
the poset `Q`, and let `p ∈ K` be a condition of the poset of targets. Let `B` be a finite set of
cofinal branches of targets in `K`, restricted to `δ`, which pass through no node of the antichain
of `p`. The branches need not have an upper bound. Let `E ∈ K` be a dense set of pairs of
a condition of the poset of targets and a condition of `Q`. Then `E` has an element `(q, v)` in
`K` such that `q ≤ p` and `v ∈ h`, and `B` is still free for `q`.

Otherwise consider the triples `(u, β, t)` such that `u` is incompatible with `v` for every
`(q, v) ∈ E` with `q ≤ p` for which `t` is free and lies above the antichain of `q`. The
restrictions of `B` occur in them for elements `u` of `h`, so those triples which extend to all
heights below every extension of `u` form a conditional promise which is active for an element of
`h`. Adding it to `p` gives a contradiction.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-- Below every extension of `u`, and at every height from `β` on, the family `Z` contains
refinements of `t`. -/
def Ext (P L W f Z u β t : ZFSet.{u}) : Prop :=
  ∀ η ∈ W, β ⊆ η → ∀ v ∈ P, ZFSet.pair v u ∈ L → ∃ w ∈ P, ZFSet.pair w v ∈ L ∧ ∃ s ∈ f,
    On L Z w η s ∧ Above s t

/-- At some height no extension of `u` puts a refinement of `t` into the family `Z`. -/
def Stop (P L W f Z u β t : ZFSet.{u}) : Prop :=
  ∃ η ∈ W, β ⊆ η ∧ ∀ v ∈ P, ZFSet.pair v u ∈ L → ∀ s ∈ f, On L Z v η s → ¬ Above s t

/-- The relation `Ext` is bounded. -/
theorem pureDelta0_ext (P L W f Z u β t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Ext (ρ P) (ρ L) (ρ W) (ρ f) (ρ Z) (ρ u) (ρ β) (ρ t)) :=
  (PureDelta0.ball W ((PureDelta0.subset (β + 1) 0).imp (.ball (P + 1)
    ((PureDelta0.pair_mem 0 (u + 2) (L + 2)).imp (.bex (P + 2)
      ((PureDelta0.pair_mem 0 1 (L + 3)).and (.bex (f + 3)
        ((pureDelta0_on (L + 4) (Z + 4) 1 3 0).and (pureDelta0_above 0 (t + 4)))))))))).of_iff
          fun _ ↦ Iff.rfl

/-- The relation `Stop` is bounded. -/
theorem pureDelta0_stop (P L W f Z u β t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Stop (ρ P) (ρ L) (ρ W) (ρ f) (ρ Z) (ρ u) (ρ β) (ρ t)) :=
  (PureDelta0.bex W ((PureDelta0.subset (β + 1) 0).and (.ball (P + 1)
    ((PureDelta0.pair_mem 0 (u + 2) (L + 2)).imp (.ball (f + 2)
      ((pureDelta0_on (L + 3) (Z + 3) 1 2 0).imp (pureDelta0_above 0 (t + 3)).not)))))).of_iff
        fun _ ↦ Iff.rfl

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {T S x y c d e s t u v a b p q r w h α β γ δ η B D E F G X Z θ K : ZFSet.{u}}

/-- A filter on the conditions of `Q` in the submodel `K` which meets all dense sets in `K`. -/
structure IsFilt (Q : ForcingPoset V) (K h : ZFSet.{u}) : Prop where
  mem : ∀ q ∈ h, q ∈ Q.P ∧ q ∈ K
  up : ∀ q ∈ h, ∀ r ∈ K, Q.Le q r → r ∈ h
  directed : ∀ p ∈ h, ∀ q ∈ h, ∃ r ∈ h, Q.Le r p ∧ Q.Le r q
  meets : ∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ d ∈ D, d ∈ h

variable (V Q) in
/-- The members of `Z` which have refinements in `Z` at all higher heights. -/
def hull (Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ u w, z = ZFSet.pair u w ∧ ∃ β t, w = ZFSet.pair β t ∧
    Ext Q.P Q.le (aleph1In V) (tfins V Q) Z u β t) Z

/-- The defining property of the hull. -/
theorem mem_hull : ZFSet.pair u (ZFSet.pair β t) ∈ hull V Q Z ↔
    ZFSet.pair u (ZFSet.pair β t) ∈ Z ∧ Ext Q.P Q.le (aleph1In V) (tfins V Q) Z u β t := by
  rw [hull, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨u, _, rfl, β, t, rfl, h⟩⟩
  rintro ⟨_, _, he, _, _, he', h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact h

/-- `Ext` passes to stronger conditions. -/
theorem Ext.mono {W f : ZFSet.{u}} (h : Ext Q.P Q.le W f Z u β t) (hv : Q.Le v u) :
    Ext Q.P Q.le W f Z v β t := fun η hη hs w hw hwv ↦ h η hη hs w hw (Q.le_trans hwv hv)

/-- The conditions which decide whether `t` has refinements at all heights form a dense set. -/
theorem dense_decided {W f : ZFSet.{u}} (hp : p ∈ Q.P) : ∃ q ∈ Q.P, Q.Le q p ∧
    (Ext Q.P Q.le W f Z q β t ∨ Stop Q.P Q.le W f Z q β t) := by
  by_cases h : Ext Q.P Q.le W f Z p β t
  · exact ⟨p, hp, .refl hp, .inl h⟩
  simp only [Ext, not_forall] at h
  obtain ⟨η, hη, hs, v, hv, hvp, hno⟩ := h
  exact ⟨v, hv, hvp, .inr ⟨η, hη, hs, fun w hw hwv s hsf hon hst ↦
    hno ⟨w, hw, hwv, s, hsf, hon, hst⟩⟩⟩

/-- The set of the conditions which decide this is in the submodel. -/
theorem decided_mem (hK : Model V θ K) (hH : Has V Q K) (hZ : Z ∈ K) (hβ : β ∈ K) (ht : t ∈ K) :
    ZFSet.sep (fun q ↦ Ext Q.P Q.le (aleph1In V) (tfins V Q) Z q β t ∨
      Stop Q.P Q.le (aleph1In V) (tfins V Q) Z q β t) Q.P ∈ K :=
  hK.sep hH.carrier ((pureDelta0_ext 1 2 3 4 5 0 6 7).or (pureDelta0_stop 1 2 3 4 5 0 6 7))
    [Q.P, Q.le, aleph1In V, tfins V Q, Z, β, t]
    (by simp [hH.carrier, hH.le, hK.aleph1 hβ, hH.fins, hZ, hβ, ht]) fun _ _ ↦ Iff.rfl

/-- A height witnessing `Stop` can be found in the submodel. -/
theorem Stop.exists_mem (hK : Model V θ K) (hH : Has V Q K) (hZ : Z ∈ K) (hβ : β ∈ K) (ht : t ∈ K)
    (hq : q ∈ K) (h : Stop Q.P Q.le (aleph1In V) (tfins V Q) Z q β t) :
    ∃ η ∈ Model.height V K, β ⊆ η ∧ ∀ v, Q.Le v q → ∀ s ∈ tfins V Q, On Q.le Z v η s →
      ¬ Above s t := by
  obtain ⟨η, hηK, hη, hs, hno⟩ := hK.witness (hK.aleph1 hβ) (P := fun η ↦ β ⊆ η ∧ ∀ v ∈ Q.P,
      ZFSet.pair v q ∈ Q.le → ∀ s ∈ tfins V Q, On Q.le Z v η s → ¬ Above s t)
    (R := fun ρ ↦ ρ 1 ⊆ ρ 0 ∧ ∀ v ∈ ρ 2, ZFSet.pair v (ρ 3) ∈ ρ 4 → ∀ s ∈ ρ 5,
      On (ρ 4) (ρ 6) v (ρ 0) s → ¬ Above s (ρ 7))
    ((PureDelta0.subset 1 0).and (.ball 2 ((PureDelta0.pair_mem 0 4 5).imp (.ball 6
      ((pureDelta0_on 6 8 1 2 0).imp (pureDelta0_above 0 9).not)))))
    [β, Q.P, q, Q.le, tfins V Q, Z, t]
    (by simp [hβ, hH.carrier, hq, hH.le, hH.fins, hZ, ht]) (fun _ _ ↦ Iff.rfl) h
  exact ⟨η, mem_height hηK hη, hs, fun v hv ↦ hno v hv.mem_left hv⟩

/-- In a family which is closed under stronger conditions, membership is the same as `On`. -/
theorem mem_of_on'
    (hd : ∀ u v β t, ZFSet.pair u (ZFSet.pair β t) ∈ Z → Q.Le v u →
      ZFSet.pair v (ZFSet.pair β t) ∈ Z) (h : On Q.le Z u β t) :
    ZFSet.pair u (ZFSet.pair β t) ∈ Z := by
  obtain ⟨v, _, h, hu, rfl⟩ := h
  exact hd v u β t h hu

/-- The hull of a family closed under stronger conditions and restrictions is a conditional
promise. -/
theorem hull_mem_proms (hQ : HasCCC V Q) (hZV : Z ∈ V) (hZs : Z ⊆ triples V Q)
    (hd : ∀ u v β t, ZFSet.pair u (ZFSet.pair β t) ∈ Z → Q.Le v u →
      ZFSet.pair v (ZFSet.pair β t) ∈ Z)
    (hl : ∀ u β t, ZFSet.pair u (ZFSet.pair β t) ∈ Z → ∀ c ∈ t, Lev c β)
    (hc : ∀ u β t γ s, ZFSet.pair u (ZFSet.pair β t) ∈ Z → ZFSet.pair u (ZFSet.pair γ s) ∈ Z →
      Above s t → ∀ η ∈ aleph1In V, β ⊆ η → η ⊆ γ →
        ZFSet.pair u (ZFSet.pair η (cut V s η)) ∈ Z) : hull V Q Z ∈ proms V Q := by
  refine mem_proms.mpr ⟨sep_mem_of_definable (((PureDelta0.bex_pair 0 (.bex_pair 0
    (pureDelta0_ext 5 6 7 8 9 3 1 0))).toDefinable1 (M := V)
      [Q.P, Q.le, aleph1In V, tfins V Q, Z] (by
        simp [Q.P_mem, Q.le_mem, aleph1In_mem, tfins_mem, hZV])).of_iff fun _ _ ↦ Iff.rfl) hZV,
    fun _ h ↦ hZs (ZFSet.sep_subset h), fun u hu β hβ t ht hon ↦ ?_⟩
  obtain ⟨htZ, hex⟩ : ZFSet.pair u (ZFSet.pair β t) ∈ Z ∧
      Ext Q.P Q.le (aleph1In V) (tfins V Q) Z u β t := by
    obtain ⟨v, _, h, huv, rfl⟩ := hon
    exact ⟨hd _ _ _ _ (mem_hull.mp h).1 huv, (mem_hull.mp h).2.mono huv⟩
  refine ⟨hl u β t htZ, fun γ hγ hβγ ↦ ?_⟩
  obtain ⟨θ, K, hK, hH, hk⟩ := exists_model_has Q [Z, γ, β, t] (by
    simp [hZV, trans aleph1In_mem hγ, trans aleph1In_mem hβ, trans tfins_mem ht])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hZK, hγK, hβK, htK⟩ := hk
  have hδ := hK.height_mem
  have ho := isOrdinal_aleph1In.mem hδ
  have hγδ := mem_height hγK hγ
  obtain ⟨u₁, hu₁P, hu₁, s, hs, hon', hst⟩ := hex _ hδ (ho.isTransitive _ (mem_height hβK hβ)) u hu
    (Q.le_refl u hu)
  have hsZ := mem_of_on' hd hon'
  obtain ⟨hsn', hsf⟩ := mem_tfins.mp hs
  have hsn := (mem_fins.mp (tfins_subset hs)).1
  have hsB (d) (hd : d ∈ s) : IsBranch V (Model.height V K) d :=
    isBranch_of_node hδ (hsn hd) (hl _ _ _ hsZ d hd)
  have hsT (T x) (hd : ZFSet.pair T x ∈ s) : T ∈ K := by
    obtain ⟨c, hc, S, y, rfl, _, _, h, rfl, -⟩ := hst _ hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact (hK.unpair (tfins_sub hK ht htK hc)).1
  have hbK := model_cut_mem hK (funs_of_nodes hsn) hsf hsT hγK
  have hbt : Above (cut V s γ) t := fun c hcs ↦ by
    obtain ⟨-, hcl, d, hd, hcd⟩ := mem_cut.mp hcs
    obtain ⟨b, hb, hbd⟩ := hst d hd
    exact ⟨b, hb, nodeLe_of_level (funs_of_nodes hsn) hd hbd hcd
      ((hl u β t htZ b hb).le.mono hβγ) hcl⟩
  have hcut {v η} (hv : Q.Le v u₁) (hη : η ∈ Model.height V K) (hγη : γ ⊆ η) :
      ZFSet.pair v (ZFSet.pair η (cut V s η)) ∈ Z :=
    hc v β t _ s (hd _ _ _ _ htZ (Q.le_trans hv hu₁)) (hd _ _ _ _ hsZ hv) hst η
      (ZFSet.mem_inter.mp hη).2 (fun _ h ↦ hγη (hβγ h)) (ho.isTransitive _ hη)
  obtain ⟨q, hqD, hqK, v, hvu, hvq⟩ := exists_meet_poset hQ hK hH.carrier hH.le
    (decided_mem hK hH hZK hγK hbK) ZFSet.sep_subset (fun p hp ↦ by
      obtain ⟨q, hq, hqp, h⟩ := dense_decided hp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hqp⟩) hu₁P
  rcases (ZFSet.mem_sep.mp hqD).2 with h | h
  · exact ⟨v, hvu.mem_left, Q.le_trans hvu hu₁, _, cut_mem_tfins (target_of_mem hsn')
      (funs_of_nodes hsn) hsf, on_of_mem (mem_hull.mpr ⟨hcut hvu hγδ fun _ h ↦ h, h.mono hvq⟩)
        (.refl hvu.mem_left), hbt⟩
  · obtain ⟨η, hη, hγη, hno⟩ := h.exists_mem hK hH hZK hγK hbK hqK
    exact (hno v hvq _ (cut_mem_tfins (target_of_mem hsn') (funs_of_nodes hsn) hsf)
      (on_of_mem (hcut hvu hη hγη) (.refl hvu.mem_left)) (above_cut hsB hγδ hγη)).elim

/-- If elements of a generic filter put all restrictions of a finite set of branches into `Z`,
then some element puts the first restriction into the hull. -/
theorem cut_mem_hull (hK : Model V θ K) (hH : Has V Q K) (hh : IsFilt Q K h) (hZ : Z ∈ K)
    (hd : ∀ u v β t, ZFSet.pair u (ZFSet.pair β t) ∈ Z → Q.Le v u →
      ZFSet.pair v (ZFSet.pair β t) ∈ Z)
    (hX : ∀ d ∈ X, IsBranch V (Model.height V K) d) (hf : Set.Finite {x | x ∈ X})
    (hT : ∀ T x, ZFSet.pair T x ∈ X → T ∈ targets V Q ∧ T ∈ K) (hβ : β ∈ Model.height V K)
    (hc : ∀ γ ∈ Model.height V K, β ⊆ γ →
      ∃ u ∈ h, ZFSet.pair u (ZFSet.pair γ (cut V X γ)) ∈ Z) :
    ∃ u ∈ h, ZFSet.pair u (ZFSet.pair β (cut V X β)) ∈ hull V Q Z := by
  have hβK := (ZFSet.mem_inter.mp hβ).1
  have hcK := model_cut_mem hK (funs_of_branch hX) hf (fun T x h ↦ (hT T x h).2) hβK
  obtain ⟨q, hqD, hqh⟩ := hh.meets _ (decided_mem hK hH hZ hβK hcK) ZFSet.sep_subset
    fun p hp ↦ by
      obtain ⟨q, hq, hqp, h⟩ := dense_decided hp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hqp⟩
  rcases (ZFSet.mem_sep.mp hqD).2 with h | h
  · obtain ⟨u, hu, huZ⟩ := hc β hβ fun _ h ↦ h
    obtain ⟨r, hr, hru, hrq⟩ := hh.directed u hu q hqh
    exact ⟨r, hr, mem_hull.mpr ⟨hd _ _ _ _ huZ hru, h.mono hrq⟩⟩
  · obtain ⟨η, hη, hβη, hno⟩ := h.exists_mem hK hH hZ hβK hcK (hh.mem q hqh).2
    obtain ⟨u, hu, huZ⟩ := hc η hη hβη
    obtain ⟨r, hr, hru, hrq⟩ := hh.directed u hu q hqh
    exact (hno r hrq _ (cut_mem_tfins (fun T x h ↦ (hT T x h).1) (funs_of_branch hX) hf)
      (on_of_mem huZ hru) (above_cut hX hβ hβη)).elim

/-- Some element of `E` below `p` has nodes of height at most `β`, leaves `t` free, and has a
second component which satisfies `A`. -/
private def Wit (E p β t : ZFSet.{u}) (A : ZFSet.{u} → Prop) : Prop :=
  ∃ e ∈ E, ∃ q v, e = ZFSet.pair q v ∧ CondLe q p ∧ (∃ b G, q = ZFSet.pair b G ∧
    (∀ d ∈ b, LevLe d β) ∧ Free t b) ∧ A v

private theorem Wit.imp {A A' : ZFSet.{u} → Prop} (h : Wit E p β t A) (hA : ∀ v, A v → A' v) :
    Wit E p β t A' := by
  obtain ⟨e, he, q, v, h₁, h₂, h₃, h₄⟩ := h
  exact ⟨e, he, q, v, h₁, h₂, h₃, hA v h₄⟩

/-- The triples defining the obstruction. -/
private def Bad (P L E p α s u β t : ZFSet.{u}) : Prop :=
  α ⊆ β ∧ (∀ c ∈ t, Lev c β) ∧ Above t s ∧
    ¬ Wit E p β t fun v ↦ ∃ r ∈ P, ZFSet.pair r u ∈ L ∧ ZFSet.pair r v ∈ L

private theorem pureDelta0_wit (E p β t : ℕ) {A : (ℕ → ZFSet.{u}) → Prop} (hA : PureDelta0 A) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ e ∈ ρ E, ∃ q v, e = ZFSet.pair q v ∧ CondLe q (ρ p) ∧
      (∃ b G, q = ZFSet.pair b G ∧ (∀ d ∈ b, LevLe d (ρ β)) ∧ Free (ρ t) b) ∧
        A (envCons v (envCons q (envCons e ρ)))) :=
  (PureDelta0.bex E (.bex_pair 0 ((pureDelta0_condLe 1 (p + 3)).and ((PureDelta0.bex_pair 1
    ((PureDelta0.ball 1 (pureDelta0_levLe 0 (β + 6))).and (pureDelta0_free (t + 5) 1))).and
      hA)))).of_iff fun _ ↦ Iff.rfl

private theorem pureDelta0_bad : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ u w, ρ 0 = ZFSet.pair u w ∧
    ∃ β t, w = ZFSet.pair β t ∧ Bad (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) u β t) :=
  (PureDelta0.bex_pair 0 (.bex_pair 0 ((PureDelta0.subset 9 1).and ((PureDelta0.ball 0
    (pureDelta0_lev 0 2)).and ((pureDelta0_above 0 10).and (pureDelta0_wit 7 8 1 0
      (A := fun ρ ↦ ∃ r ∈ ρ 8, ZFSet.pair r (ρ 6) ∈ ρ 9 ∧ ZFSet.pair r (ρ 0) ∈ ρ 9)
      (.bex 8 ((PureDelta0.pair_mem 0 7 10).and (PureDelta0.pair_mem 0 1 10)))).not))))).of_iff
        fun _ ↦ Iff.rfl

/-- **The avoidance lemma.** A dense set of pairs in the submodel is met below `p` and in a given
generic filter by a pair of the submodel for which finitely many given branches remain free. -/
theorem exists_free_extension (hQ : HasCCC V Q) (hK : Model V θ K) (hH : Has V Q K)
    (hh : IsFilt Q K h) (hp : p ∈ conds V Q) (hpK : p ∈ K) (hEK : E ∈ K)
    (hEs : E ⊆ ZFSet.prod (conds V Q) Q.P)
    (hE : ∀ p ∈ conds V Q, ∀ u ∈ Q.P, ∃ q v, ZFSet.pair q v ∈ E ∧ CondLe q p ∧ Q.Le v u)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ targets V Q ∧ T ∈ K)
    (hfree : ∀ a F, p = ZFSet.pair a F → Free B a) :
    ∃ q v, ZFSet.pair q v ∈ E ∧ q ∈ K ∧ v ∈ h ∧ CondLe q p ∧
      ∀ b G, q = ZFSet.pair b G → Free B b := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  have haK := (hK.unpair hpK).1
  have h1K := hK.aleph1 hpK
  have hFs := funs_of_branch hB
  have hBt (T x) (h : ZFSet.pair T x ∈ B) := (hBT T x h).1
  have hBK (T x) (h : ZFSet.pair T x ∈ B) := (hBT T x h).2
  have ha := hfree a F rfl
  obtain ⟨-, -, -, -, α₀, hα₀, hl₀, -⟩ := pair_mem_conds.mp hp
  obtain ⟨α, hαK, hα, hl⟩ := hK.witness h1K (P := fun α ↦ ∀ c ∈ a, LevLe c α)
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)) [a] (by simpa using haK) (fun _ _ ↦ Iff.rfl)
    ⟨α₀, hα₀, hl₀⟩
  have hαδ := mem_height hαK hα
  let s := cut V B α
  have hsK : s ∈ K := model_cut_mem hK hFs hBf hBK hαK
  let Z := ZFSet.sep (fun z ↦ ∃ u w, z = ZFSet.pair u w ∧ ∃ β t, w = ZFSet.pair β t ∧
    Bad Q.P Q.le E (ZFSet.pair a F) α s u β t) (triples V Q)
  have hZK : Z ∈ K := hK.sep (hH.triples hK) pureDelta0_bad
    [Q.P, Q.le, E, ZFSet.pair a F, α, s]
    (by simp [hH.carrier, hH.le, hEK, hpK, hαK, hsK]) fun _ _ ↦ Iff.rfl
  have hZs : Z ⊆ triples V Q := ZFSet.sep_subset
  have hZ {u β t} : ZFSet.pair u (ZFSet.pair β t) ∈ Z ↔
      (u ∈ Q.P ∧ β ∈ aleph1In V ∧ t ∈ tfins V Q) ∧ Bad Q.P Q.le E (ZFSet.pair a F) α s u β t := by
    rw [ZFSet.mem_sep, triples, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨u, _, rfl, β, t, rfl, h⟩⟩
    rintro ⟨_, _, he, _, _, he', h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  have hdown (u v β t) (hz : ZFSet.pair u (ZFSet.pair β t) ∈ Z) (hv : Q.Le v u) :
      ZFSet.pair v (ZFSet.pair β t) ∈ Z := by
    obtain ⟨⟨-, h₁⟩, h₂, h₃, h₄, h₅⟩ := hZ.mp hz
    exact hZ.mpr ⟨⟨hv.mem_left, h₁⟩, h₂, h₃, h₄, fun h ↦ h₅ (h.imp fun w ⟨r, hr, h, h'⟩ ↦
      ⟨r, hr, Q.le_trans h hv, h'⟩)⟩
  have hsa : Free s a := fun c hc e he hec ↦ by
    obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
    exact ha d hd e he (hec.trans hcd)
  by_contra hno
  push Not at hno
  -- every restriction of `B` is put into the family by an element of the filter
  have hBZ (γ) (hγ : γ ∈ Model.height V K) (hαγ : α ⊆ γ) :
      ∃ u ∈ h, ZFSet.pair u (ZFSet.pair γ (cut V B γ)) ∈ Z := by
    obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp hγ
    have hcK := model_cut_mem hK hFs hBf hBK hγK
    let D := ZFSet.sep (fun u ↦ (¬ Wit E (ZFSet.pair a F) γ (cut V B γ) fun v ↦ ∃ r ∈ Q.P,
      ZFSet.pair r u ∈ Q.le ∧ ZFSet.pair r v ∈ Q.le) ∨ Wit E (ZFSet.pair a F) γ (cut V B γ)
        fun v ↦ ZFSet.pair u v ∈ Q.le) Q.P
    have hD : D ∈ K := hK.sep hH.carrier ((pureDelta0_wit 1 2 3 4
        (A := fun ρ ↦ ∃ r ∈ ρ 8, ZFSet.pair r (ρ 3) ∈ ρ 9 ∧ ZFSet.pair r (ρ 0) ∈ ρ 9)
        (.bex 8 ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)))).not.or
          (pureDelta0_wit 1 2 3 4 (A := fun ρ ↦ ZFSet.pair (ρ 3) (ρ 0) ∈ ρ 9)
            (PureDelta0.pair_mem 3 0 9)))
      [E, ZFSet.pair a F, γ, cut V B γ, Q.P, Q.le]
      (by simp [hEK, hpK, hγK, hcK, hH.carrier, hH.le]) fun _ _ ↦ Iff.rfl
    obtain ⟨u, huD, huh⟩ := hh.meets D hD ZFSet.sep_subset fun u hu ↦ by
      by_cases hw : Wit E (ZFSet.pair a F) γ (cut V B γ) fun v ↦ ∃ r ∈ Q.P,
          ZFSet.pair r u ∈ Q.le ∧ ZFSet.pair r v ∈ Q.le
      · obtain ⟨e, he, q, v, h₁, h₂, h₃, r, hr, hru, hrv⟩ := hw
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr ⟨e, he, q, v, h₁, h₂, h₃, hrv⟩⟩, hru⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl hw⟩, .refl hu⟩
    obtain ⟨huP, hu⟩ := ZFSet.mem_sep.mp huD
    refine ⟨u, huh, hZ.mpr ⟨⟨huP, hγ1, cut_mem_tfins hBt hFs hBf⟩, hαγ,
      fun c hc ↦ (mem_cut.mp hc).2.1, above_cut hB hαδ hαγ, hu.resolve_right fun hw ↦ ?_⟩⟩
    have huK := (hh.mem u huh).2
    obtain ⟨_, heK, he, q, v, rfl, hqp, ⟨b, G, rfl, hbl, hbf⟩, huv⟩ := hK.witness hEK
      (P := fun e ↦ ∃ q v, e = ZFSet.pair q v ∧ CondLe q (ZFSet.pair a F) ∧
        (∃ b G, q = ZFSet.pair b G ∧ (∀ d ∈ b, LevLe d γ) ∧ Free (cut V B γ) b) ∧
          ZFSet.pair u v ∈ Q.le)
      (R := fun ρ ↦ ∃ q v, ρ 0 = ZFSet.pair q v ∧ CondLe q (ρ 1) ∧
        (∃ b G, q = ZFSet.pair b G ∧ (∀ d ∈ b, LevLe d (ρ 2)) ∧ Free (ρ 3) b) ∧
          ZFSet.pair (ρ 4) v ∈ ρ 5)
      (.bex_pair 0 ((pureDelta0_condLe 1 3).and ((PureDelta0.bex_pair 1
        ((PureDelta0.ball 1 (pureDelta0_levLe 0 7)).and (pureDelta0_free 7 1))).and
          (PureDelta0.pair_mem 6 0 7))))
      [ZFSet.pair a F, γ, cut V B γ, u, Q.le] (by simp [hpK, hγK, hcK, huK, hH.le])
      (fun _ _ ↦ Iff.rfl) hw
    obtain ⟨hqK, hvK⟩ := hK.unpair heK
    obtain ⟨b', G', he', hnf⟩ := hno _ v he hqK (hh.up u huh v hvK huv) hqp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    refine hnf fun d hd e he hed ↦ ?_
    obtain ⟨c, hc, hcd⟩ := (hB d hd).exists_cut hd hγ
    exact hbf c hc e he (nodeLe_of_level hFs hd hed hcd (hbl e he) (mem_cut.mp hc).2.1)
  have hhull : hull V Q Z ∈ proms V Q := by
    refine hull_mem_proms hQ (hK.trans hZK) hZs hdown (fun u β t h ↦ (hZ.mp h).2.2.1) ?_
    intro u β t γ r ht hr hrt η hη hβη hηγ
    obtain ⟨-, hαβ, -, hts, -⟩ := hZ.mp ht
    obtain ⟨⟨hu, hγ, hrf⟩, hαγ, hrl, hrs, hrn⟩ := hZ.mp hr
    obtain ⟨hrn', hrfin⟩ := mem_tfins.mp hrf
    have hrN : r ⊆ nodes V := fun _ h ↦ tnodes_subset (hrn' h)
    have hrF := funs_of_nodes hrN
    have hαη : α ⊆ η := fun _ h ↦ hβη (hαβ h)
    refine hZ.mpr ⟨⟨hu, hη, cut_mem_tfins (target_of_mem hrn') hrF hrfin⟩, hαη,
      fun c hc ↦ (mem_cut.mp hc).2.1, fun c hc ↦ ?_, ?_⟩
    · obtain ⟨-, hcl, d, hd, hcd⟩ := mem_cut.mp hc
      obtain ⟨b, hb, hbd⟩ := hrs d hd
      exact ⟨b, hb, nodeLe_of_level hrF hd hbd hcd ((mem_cut.mp hb).2.1.le.mono hαη) hcl⟩
    · rintro ⟨e, he, q, v, rfl, hqp, ⟨b, G, rfl, hbl, hbf⟩, hv⟩
      refine hrn ⟨_, he, _, v, rfl, hqp, ⟨b, G, rfl, fun e he ↦ (hbl e he).mono hηγ,
        fun d hd e he hed ↦ ?_⟩, hv⟩
      obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp (hrN hd)
      have hdx := lev_pair.mp (hrl _ hd)
      obtain ⟨y, hy, hyd, hyx⟩ := exists_restrict (mem_trees.mp hT).2 hx hη (hdx.symm ▸ hηγ)
      have hle : NodeLe (ZFSet.pair T y) (ZFSet.pair T x) := nodeLe_pair.mpr ⟨rfl, hyx⟩
      have hyl : Lev (ZFSet.pair T y) η := lev_pair.mpr hyd
      exact hbf _ (mem_cut.mpr ⟨pair_mem_nodes.mpr ⟨hT, hy⟩, hyl, _, hd, hle⟩) e he
        (nodeLe_of_level hrF hd hed hle (hbl e he) hyl)
  obtain ⟨u, huh, hu⟩ := cut_mem_hull hK hH hh hZK hdown hB hBf hBT hαδ hBZ
  have huP := (hh.mem u huh).1
  have hp' := insert_promise hQ hp hhull hα fun β hβ hαβ w r hr ↦ by
    obtain ⟨w', _, hr, -, rfl⟩ := hr
    obtain ⟨⟨-, -, hrf⟩, -, -, hrs, -⟩ := hZ.mp (mem_hull.mp hr).1
    exact hsa.above hl (fun c hc ↦ (mem_cut.mp hc).2.1) (mem_fins.mp (tfins_subset hrf)).1 hrs
  obtain ⟨q, v, hqE, hqp, hvu⟩ := hE _ hp' u huP
  have hq := (ZFSet.pair_mem_prod.mp (hEs hqE)).1
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hq
  obtain ⟨-, -, -, -, β, hβ, hbl, hbs⟩ := pair_mem_conds.mp hq
  obtain ⟨hab, hFG⟩ := condLe_pair.mp hqp
  obtain ⟨v', hv', hvv, r, -, hr, -, hrf⟩ := hbs _ (hFG (ZFSet.mem_insert _ _)) ∅ empty_mem_tfins v
    hvu.mem_left (on_of_mem hu hvu).act
  obtain ⟨w, _, hrZ, hvw, rfl⟩ := hr
  exact (hZ.mp (mem_hull.mp hrZ).1).2.2.2.2 ⟨_, hqE, _, v, rfl, condLe_pair.mpr ⟨hab, fun _ h ↦
    hFG (ZFSet.mem_insert_of_mem _ h)⟩, ⟨b, G, rfl, hbl, hrf⟩, v', hv', hvw, hvv⟩

end TopologyByExample.Forcing.EightModels.Mixed
