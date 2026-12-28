/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Ray
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# States of the fusion

A state at level `n` consists of a condition around a point and a condition of the pool above it
which meets the `n`-th requirement. It is followed by two states at the next level. The first has
the same point and the same family on a smaller tree. The second has a new point which lies in no
set of the family containing the old point. The trees of the two states have only finitely many
nodes in common, and the family of the second one contains the family of the given state.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {E D F F' F₁ T T' T₀ T₁ S a a₀ a₁ n x y y₁ z : ZFSet.{u}}

/-- The set of candidates for points. -/
noncomputable abbrev curves (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  powersetIn V (ZFSet.prod ZFSet.omega (zfNat 2))

/-- The candidates for points form a set of the model. -/
theorem curves_mem : curves V ∈ V :=
  powersetIn_mem (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2)))

/-- Points of the model are candidates. -/
theorem mem_curves (hy : y ∈ V) (h : IsPoint y) : y ∈ curves V :=
  (mem_powersetIn (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2)))).mpr ⟨hy, h.1⟩

/-- The code of a state. -/
noncomputable abbrev code (T F y a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair T F) (ZFSet.pair y a)

omit [TransitiveModel V] in
/-- The components of a state are determined by its code. -/
theorem code_inj (h : code T F y a = code T' F' y₁ a₁) : T = T' ∧ F = F' ∧ y = y₁ ∧ a = a₁ := by
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨h₅, h₆⟩ := ZFSet.pair_inj.mp h₂
  exact ⟨h₃, h₄, h₅, h₆⟩

/-- A state at level `n`. -/
structure Level (V : Set ZFSet.{u}) [TransitiveModel V] (E D n T F y a : ZFSet.{u}) : Prop where
  ray : Ray V E D T F y
  mem : y ∈ V
  req : ZFSet.pair n a ∈ D
  le : (promisePoset V).Le (ZFSet.pair T F) a
  stem : ∃ t ∈ rndBinSeqs.{u}, t ⊆ y ∧ n ⊆ dom t ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v

/-- The trees `S` and `T` have only finitely many common nodes. -/
def Apart (S T : ZFSet.{u}) : Prop := ∃ m ∈ ZFSet.omega.{u}, ∀ v ∈ S, v ∈ T → dom v ⊆ m

/-- The relation between a state and its two successors. -/
structure Splits (V : Set ZFSet.{u}) [TransitiveModel V] (T F y T₀ T₁ F₁ y₁ : ZFSet.{u}) :
    Prop where
  left : T₀ ⊆ T
  right : T₁ ⊆ T
  family : F ⊆ F₁
  ne : y₁ ≠ y
  avoid : ∀ b ∈ F, Branch b y → ¬Branch b y₁
  apart : Apart T₀ T₁

/-- The coded form of a state. -/
def IsState (V : Set ZFSet.{u}) [TransitiveModel V] (E D n x : ZFSet.{u}) : Prop :=
  ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V, ∃ a ∈ E, x = code T F y a ∧
    Level V E D n T F y a

/-- The coded form of the relation between a state and its successors. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (E D n x z₀ z₁ : ZFSet.{u}) : Prop :=
  ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V, ∃ a ∈ E, x = code T F y a ∧
    ∃ T₀ ∈ nodeSets V, ∃ a₀ ∈ E, z₀ = code T₀ F y a₀ ∧
    ∃ T₁ ∈ nodeSets V, ∃ F₁ ∈ families V, ∃ y₁ ∈ curves V, ∃ a₁ ∈ E, z₁ = code T₁ F₁ y₁ a₁ ∧
      Splits V T F y T₀ T₁ F₁ y₁ ∧ IsState V E D (insert n n) z₀ ∧ IsState V E D (insert n n) z₁

omit [TransitiveModel V] in
private theorem laver_eq {T s C : ZFSet.{u}} : C = subtreeAt T s ↔
    (∀ v ∈ C, v ∈ T ∧ (v ⊆ s ∨ s ⊆ v)) ∧ ∀ v ∈ T, v ⊆ s ∨ s ⊆ v → v ∈ C :=
  ⟨fun h ↦ h ▸ ⟨fun _ hv ↦ ZFSet.mem_sep.mp hv, fun _ hv h ↦ ZFSet.mem_sep.mpr ⟨hv, h⟩⟩,
    fun ⟨h, h'⟩ ↦ ZFSet.ext fun v ↦ ⟨fun hv ↦ ZFSet.mem_sep.mpr (h v hv), fun hv ↦
      h' v (ZFSet.mem_sep.mp hv).1 (ZFSet.mem_sep.mp hv).2⟩⟩

private theorem definable_ray (hE : E ∈ V) (hD : D ∈ V) : Definable3 V (Ray V E D) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hP := (promisePoset V).P_mem
  have hl := definable_le (promisePoset V)
  have hs : Definable3 V fun C T s ↦ C = subtreeAt T s := by
    have h : Definable3 V fun C T s ↦ (∀ v ∈ C, v ∈ T ∧ (v ⊆ s ∨ s ⊆ v)) ∧
      ∀ v ∈ T, v ⊆ s ∨ s ⊆ v → v ∈ C := by zfdef
    exact h.of_iff fun _ _ ↦ laver_eq.symm
  have h : Definable3 V fun T F y ↦ ZFSet.pair T F ∈ (promisePoset V).P ∧ IsPoint y ∧
      (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → t ∈ T) ∧
      (∀ u ∈ T, ¬u ⊆ y → ∃ T' ∈ nodeSets V, ∃ F' ∈ families V, ZFSet.pair T' F' ∈ E ∧ u ∈ T' ∧
        (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair T F) ∧ ∀ v ∈ T', v ⊆ u ∨ u ⊆ v) ∧
      (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ u ∈ T, t ⊆ u ∧ ¬u ⊆ y) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ s ∈ rndBinSeqs.{u},
        t ⊆ s ∧ s ⊆ y ∧ ∃ a ∈ E, ZFSet.pair n a ∈ D ∧
          (promisePoset V).Le (ZFSet.pair (subtreeAt T s) F) a := by
    zfdef [hl, hs]
    exact fun _ h _ h' ↦ subtreeAt_mem h h'
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩,
    fun h ↦ ⟨h.cond, h.point, h.branch, h.off, h.split, h.cones⟩⟩

private theorem definable_isState (hE : E ∈ V) (hD : D ∈ V) : Definable2 V (IsState V E D) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h₃ := curves_mem (V := V)
  have hl := definable_le (promisePoset V)
  have hr := definable_ray hE hD
  have h : Definable2 V fun n x ↦ ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V, ∃ a ∈ E,
      x = ZFSet.pair (ZFSet.pair T F) (ZFSet.pair y a) ∧ Ray V E D T F y ∧ ZFSet.pair n a ∈ D ∧
      (promisePoset V).Le (ZFSet.pair T F) a ∧
      ∃ t ∈ rndBinSeqs.{u}, t ⊆ y ∧ n ⊆ dom t ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v := by
    zfdef [hl, hr]
  refine h.of_iff fun ρ _ ↦ ?_
  unfold IsState
  refine exists_congr fun T ↦ and_congr_right fun _ ↦ exists_congr fun F ↦ and_congr_right fun _ ↦
    exists_congr fun y ↦ and_congr_right fun hy ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, trans h₃ hy, b, c, d⟩,
        fun h ↦ ⟨h.ray, h.req, h.le, h.stem⟩⟩

/-- The relation between a state and its successors is definable. -/
theorem definable_step (hE : E ∈ V) (hD : D ∈ V) :
    DefinablePred V fun ρ ↦ Step V E D (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h₃ := curves_mem (V := V)
  have hs := definable_isState hE hD
  have hb := definable_branch (V := V)
  have h : DefinablePred V fun ρ ↦ ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V, ∃ a ∈ E,
      ρ 1 = ZFSet.pair (ZFSet.pair T F) (ZFSet.pair y a) ∧
      ∃ T₀ ∈ nodeSets V, ∃ a₀ ∈ E, ρ 2 = ZFSet.pair (ZFSet.pair T₀ F) (ZFSet.pair y a₀) ∧
      ∃ T₁ ∈ nodeSets V, ∃ F₁ ∈ families V, ∃ y₁ ∈ curves V, ∃ a₁ ∈ E,
        ρ 3 = ZFSet.pair (ZFSet.pair T₁ F₁) (ZFSet.pair y₁ a₁) ∧
        (T₀ ⊆ T ∧ T₁ ⊆ T ∧ F ⊆ F₁ ∧ ¬y₁ = y ∧ (∀ b ∈ F, Branch b y → ¬Branch b y₁) ∧
          ∃ m ∈ ZFSet.omega.{u}, ∀ v ∈ T₀, v ∈ T₁ → dom v ⊆ m) ∧
        IsState V E D (insert (ρ 0) (ρ 0)) (ρ 2) ∧ IsState V E D (insert (ρ 0) (ρ 0)) (ρ 3) := by
    zfdef [hs, hb]
  refine h.of_iff fun ρ _ ↦ ?_
  unfold Step
  have key (T F y T₀ T₁ F₁ y₁ : ZFSet.{u}) : (T₀ ⊆ T ∧ T₁ ⊆ T ∧ F ⊆ F₁ ∧ ¬y₁ = y ∧
      (∀ b ∈ F, Branch b y → ¬Branch b y₁) ∧ ∃ m ∈ ZFSet.omega.{u}, ∀ v ∈ T₀, v ∈ T₁ → dom v ⊆ m) ↔
        Splits V T F y T₀ T₁ F₁ y₁ :=
    ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩, fun h ↦
      ⟨h.left, h.right, h.family, h.ne, h.avoid, h.apart⟩⟩
  simp only [key]

/-- Replacing the family of a condition around a point by an equivalent one. -/
theorem Ray.congr (h : Ray V E D T F y)
    (h₁ : (promisePoset V).Le (ZFSet.pair T F') (ZFSet.pair T F))
    (h₂ : (promisePoset V).Le (ZFSet.pair T F) (ZFSet.pair T F')) : Ray V E D T F' y := by
  refine ⟨h₁.mem_left, h.point, h.branch, fun u hu hn ↦ ?_, h.split, fun n hn t ht hty ↦ ?_⟩
  · obtain ⟨T', hT, G, hG, hE, hu', hl, hc⟩ := h.off u hu hn
    exact ⟨T', hT, G, hG, hE, hu', hl.trans h₂, hc⟩
  · obtain ⟨s, hs, hts, hsy, a, ha, haD, hl⟩ := h.cones n hn t ht hty
    refine ⟨s, hs, hts, hsy, a, ha, haD, .trans ?_ hl⟩
    have hsT := h.branch s hs hsy
    obtain ⟨⟨hr, ht'⟩, ⟨hr', ht⟩, -, hb⟩ := le_iff.mp h₁
    exact le_iff.mpr ⟨⟨hr, ht'.subtree hsT⟩, ⟨hr', ht.subtree hsT⟩, fun _ h ↦ h, fun S hS ↦
      hb S fun _ h ↦ (ZFSet.mem_sep.mp (hS h)).1⟩

/-- The tree of a condition around a point can be cut down to a cone at a long initial segment of
the point. -/
theorem Ray.trim (h : Ray V E D T F y) (hy : y ∈ V) (n k : ℕ) :
    ∃ s ∈ rndBinSeqs.{u}, s ⊆ y ∧ zfNat k ⊆ dom s ∧ ∃ a ∈ E,
      Level V E D (zfNat n) (subtreeAt T s) F y a := by
  have hyf := isFunction_of_isFunc h.point
  have hT := (mem_iff.mp h.cond).2
  obtain ⟨t, ht, hty, hd⟩ := exists_node h.point (max n k)
  obtain ⟨s, hs, hts, hsy, a, haE, haD, ha⟩ := h.cones _ (zfNat_mem_omega n) t ht hty
  have hsT := h.branch s hs hsy
  have hds {m : ℕ} (hm : m ≤ max n k) : zfNat m ⊆ dom s := fun _ h ↦
    finSeqs_subset_dom_of_subset hts (hd ▸ zfNat_subset_iff.mpr hm h)
  refine ⟨s, hs, hsy, hds (le_max_right _ _), a, haE, ⟨ha.mem_left, h.point, ?_, ?_, ?_, ?_⟩, hy,
    haD, ha, s, hs, hsy, hds (le_max_left _ _), fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩
  · exact fun w hw hwy ↦ ZFSet.mem_sep.mpr ⟨h.branch w hw hwy, node_comparable hyf hw hs hwy hsy⟩
  · intro u hu hny
    obtain ⟨hu, hc | hc⟩ := ZFSet.mem_sep.mp hu
    · exact (hny fun _ h ↦ hsy (hc h)).elim
    obtain ⟨T', hT', F', hF', hE, huT, hl, hv⟩ := h.off u hu hny
    obtain ⟨h₁, h₂, hsub, hb⟩ := le_iff.mp hl
    refine ⟨T', hT', F', hF', hE, huT, le_iff.mpr ⟨h₁, ⟨h₂.1, h₂.2.subtree hsT⟩, fun v hvr ↦
      ZFSet.mem_sep.mpr ⟨hsub hvr, ?_⟩, hb⟩, hv⟩
    rcases hv v hvr with h' | h'
    · exact node_comparable (finSeqs_isFunction (node_fin (hT.1.2.1 hu)))
        (hT.1.2.1 (hsub hvr)) hs h' hc
    · exact .inr fun _ h ↦ h' (hc h)
  · intro w hw hwy
    rcases node_comparable hyf hw hs hwy hsy with hws | hsw
    · obtain ⟨u, hu, hsu, hn⟩ := h.split s hs hsy
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inr hsu⟩, fun _ h ↦ hsu (hws h), hn⟩
    · obtain ⟨u, hu, hwu, hn⟩ := h.split w hw hwy
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inr fun _ h ↦ hwu (hsw h)⟩, hwu, hn⟩
  · intro m hm w hw hwy
    obtain ⟨s', hs', hws, hsy', b, hbE, hb, hb'⟩ := h.cones m hm w hw hwy
    refine ⟨s', hs', hws, hsy', b, hbE, hb, .trans ?_ hb'⟩
    have hs'T := h.branch s' hs' hsy'
    have hs'S : s' ∈ subtreeAt T s :=
      ZFSet.mem_sep.mpr ⟨hs'T, node_comparable hyf hs' hs hsy' hsy⟩
    exact le_of_subset (cone_le h.cond hs'T).mem_left (mem_iff.mp h.cond).1
      ((hT.subtree hsT).subtree hs'S) (fun v hv ↦ ZFSet.mem_sep.mpr
        ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hv).1).1, (ZFSet.mem_sep.mp hv).2⟩) fun _ h ↦ h

/-- Every state has two successors. -/
theorem Ray.exists_splits (hE : Pool V E D) (h : Ray V E D T F y) (hy : y ∈ V) (n : ℕ) :
    ∃ T₀ a₀ T₁ F₁ y₁ a₁, a₀ ∈ E ∧ a₁ ∈ E ∧ Splits V T F y T₀ T₁ F₁ y₁ ∧
      Level V E D (zfNat n) T₀ F y a₀ ∧ Level V E D (zfNat n) T₁ F₁ y₁ a₁ := by
  obtain ⟨hrF, hT⟩ := mem_iff.mp h.cond
  obtain ⟨u, hu, -, hny⟩ := h.split ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset _)
  have huB := hT.1.2.1 hu
  obtain ⟨T₂, -, F₂, -, hE₂, hu₂, hl₂, hc₂⟩ := h.off u hu hny
  obtain ⟨-, -, hs₂, hb₂⟩ := le_iff.mp hl₂
  obtain ⟨e, he, hall, hinj⟩ := hrF.count y hy h.point
  have hFV := hrF.mem
  have hN := nodeSets_mem (V := V)
  have hbr := definable_branch (V := V)
  let e' := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ F, z = ZFSet.pair n a ∧ Branch a y) e
  have hei {n a} : ZFSet.pair n a ∈ e' ↔ ZFSet.pair n a ∈ e ∧ n ∈ ZFSet.omega ∧ a ∈ F ∧
      Branch a y := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, fun ⟨h₁, h₂, h₃⟩ ↦
      ⟨n, h₁, a, h₂, rfl, h₃⟩⟩)
    rintro ⟨n', hn, a', ha, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hn, ha, h⟩
  obtain ⟨T₁, F₁, y₁, hy₁, hl₁, hray, hav⟩ := exists_ray hE hE₂ (e := e')
    (sep_mem_of_definable (by zfdef [hbr]) he) (fun n _ a b ha hb ↦ by
      obtain ⟨ha, hn, haF, -⟩ := hei.mp ha
      obtain ⟨hb, -, hbF, -⟩ := hei.mp hb
      exact hinj n hn a haF b hbF ha hb) fun n a ha S hS ht ↦ (hb₂ S hS ht).2 a (hei.mp ha).2.2.1
  have hl := hl₁.trans hl₂
  obtain ⟨⟨hr₁, ht₁⟩, -, hs, hb⟩ := le_iff.mp hl
  have hr := hr₁.union hrF
  have ht := ht₁.union (hb _ (fun _ h ↦ h) ht₁)
  have hray' : Ray V E D T₁ (F₁ ∪ F) y₁ := hray.congr
    (le_of_subset hray.cond hr ht (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    (le_iff.mpr ⟨⟨hr₁, ht₁⟩, ⟨hr, ht⟩, fun _ h ↦ h, fun S hS hS' ↦ hS'.union (hb S hS hS')⟩)
  obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs huB
  obtain ⟨s₁, -, -, -, a₁, ha₁, hL₁⟩ := hray'.trim hy₁ n 0
  obtain ⟨s₀, hs₀, hs₀y, hd₀, a₀, ha₀, hL₀⟩ := h.trim hy n m
  obtain ⟨k, hk, -⟩ := exists_isFunc_of_mem_rndBinSeqs hs₀
  have hs₁ := (le_iff.mp hl₁).2.2.1
  refine ⟨_, a₀, _, _, y₁, a₁, ha₀, ha₁, ⟨ZFSet.sep_subset, fun _ h ↦ hs (ZFSet.mem_sep.mp h).1,
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h), ?_, fun b hb hby ↦ ?_, zfNat k, zfNat_mem_omega k,
      fun v hv hv₁ ↦ ?_⟩, hL₀, hL₁⟩
  · rintro rfl
    obtain ⟨t, ht, hty, hd⟩ := exists_node h.point m
    exact hny fun _ h ↦ hty (subset_of_comparable huB ht (hc₂ t (hs₁ (hray.branch t ht hty))).symm
      (hm ▸ hd ▸ fun _ h ↦ h) h)
  · obtain ⟨n, hn, hnb⟩ := hall b hb hby
    exact hav n hn b (hei.mpr ⟨hnb, hn, hb, hby⟩)
  · obtain ⟨hvT, hvs⟩ := ZFSet.mem_sep.mp hv
    have hvB := hT.1.2.1 hvT
    rcases hvs with h' | h'
    · exact hk ▸ finSeqs_subset_dom_of_subset h'
    · refine absurd (subset_of_comparable huB hs₀ ?_ (hm ▸ hd₀)) fun h ↦ hny fun _ h' ↦ hs₀y (h h')
      have hvu := subset_of_comparable huB hvB (hc₂ v (hs₁ (ZFSet.mem_sep.mp hv₁).1)).symm
        fun _ h ↦ finSeqs_subset_dom_of_subset h' (hd₀ (hm ▸ h))
      exact node_comparable (finSeqs_isFunction (node_fin hvB)) huB hs₀ hvu h'

end TopologyByExample.Forcing.PartitionPromise
