/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.State
public import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.PartitionForcing.Fusion

/-!
# Fusion for perfect trees with promises

The states of the fusion form a binary tree. The tree of the resulting condition consists of the
nodes which belong, for every `n`, to the tree of a state at level `n`, and its family consists of
the sets of the families of all states, each cut down to the tree of its state. Consequently
countably many dense requirements can be met below one condition, the `n`-th of them by at most
`2 ^ n` conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E D F S T X W : ZFSet.{u}}

/-- An externally finite set of the model is finite in the model. -/
theorem isFiniteIn_of_finite {a : ZFSet.{u}} (ha : a ∈ V) (h : {x | x ∈ a}.Finite) :
    IsFiniteIn V a := by
  have key (K : Set ZFSet.{u}) (hK : K.Finite) : (∀ x ∈ K, x ∈ V) →
      ∃ b ∈ V, IsFiniteIn V b ∧ ∀ x, x ∈ b ↔ x ∈ K := by
    induction K, hK using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨∅, empty_mem V, isFiniteIn_empty, fun x ↦
        ⟨fun h ↦ (ZFSet.notMem_empty x h).elim, fun h ↦ h.elim⟩⟩
    | @insert x K _ _ ih =>
      intro hs
      obtain ⟨b, hb, hf, hi⟩ := ih fun _ h ↦ hs _ (.inr h)
      refine ⟨insert x b, insert_mem (hs x (.inl rfl)) hb,
        isFiniteIn_insert (hs x (.inl rfl)) hb hf, fun y ↦ ?_⟩
      rw [ZFSet.mem_insert_iff, hi, Set.mem_insert_iff]
  obtain ⟨b, -, hf, hi⟩ := key _ h fun x hx ↦ trans ha hx
  exact (ZFSet.ext fun x ↦ hi x : b = a) ▸ hf

/-- A set covered by a sequence of finite sets of the model is countable in the model. -/
theorem countable_of_levels (hX : X ∈ V) (hW : W ∈ V)
    (hc : ∀ x ∈ X, ∃ n : ℕ, ZFSet.pair (zfNat n) x ∈ W)
    (hf : ∀ n : ℕ, {x | ZFSet.pair (zfNat n) x ∈ W}.Finite) : IsCountableIn V X := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem hX
  let M := ZFSet.sep (fun m ↦ ∃ n ∈ ZFSet.omega.{u}, ∀ x ∈ X, x ∈ m ↔ ZFSet.pair n x ∈ W)
    (powersetIn V X)
  have hM : M ∈ V := sep_mem_of_definable (by zfdef) hP
  have hMc : IsCountableIn V M := by
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hM hw
      (P := fun m n ↦ ∀ x ∈ X, x ∈ m ↔ ZFSet.pair n x ∈ W) (by zfdef)
      fun m hm ↦ (ZFSet.mem_sep.mp hm).2
    refine ⟨g, hg, hgf, fun a ha b hb j _ haj hbj ↦ ?_⟩
    have h := hgs a ha
    have h' := hgs b hb
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) haj] at h
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hbj] at h'
    have hs {m} (hm : m ∈ M) := ((mem_powersetIn hX).mp (ZFSet.mem_sep.mp hm).1).2
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h' x (hs ha hx)).mpr ((h x (hs ha hx)).mp hx),
      fun hx ↦ (h x (hs hb hx)).mpr ((h' x (hs hb hx)).mp hx)⟩
  have hU := isCountableIn_sUnion_of_isCountableIn hM hMc fun m hm ↦ by
    obtain ⟨hm, n, hn, h⟩ := ZFSet.mem_sep.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hmV, hs⟩ := (mem_powersetIn hX).mp hm
    exact isCountableIn_of_isFiniteIn hmV (isFiniteIn_of_finite hmV
      ((hf n).subset fun x hx ↦ (h x (hs hx)).mp hx))
  have he : ZFSet.sUnion M = X := by
    refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · obtain ⟨m, hm, hxm⟩ := ZFSet.mem_sUnion.mp hx
      exact ((mem_powersetIn hX).mp (ZFSet.mem_sep.mp hm).1).2 hxm
    · obtain ⟨n, hn⟩ := hc x hx
      have hnV : zfNat.{u} n ∈ V := trans hw (zfNat_mem_omega n)
      exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun x ↦ ZFSet.pair (zfNat n) x ∈ W) X,
        ZFSet.mem_sep.mpr ⟨(mem_powersetIn hX).mpr ⟨sep_mem_of_definable (by zfdef) hX,
          ZFSet.sep_subset⟩, _, zfNat_mem_omega n, fun y hy ↦
            ZFSet.mem_sep.trans (and_iff_right hy)⟩, ZFSet.mem_sep.mpr ⟨hx, hn⟩⟩
  exact he ▸ hU

/-- A tree inside `T` which is thin for the cuts is thin for the family belonging to `T`. -/
theorem Thin.of_cuts (hX : ZFSet.pair T F ∈ X) (hr : Rows V F) (hT : Thin V F T) (hS : S ⊆ T)
    (h : Thin V (cuts V X) S) : Thin V F S := by
  refine ⟨h.1, fun a ha ↦ ?_⟩
  obtain ⟨b, hb, hc⟩ := exists_cut (V := V) (trans hr.mem ha) hT.1.1
  exact (hc.sparse_iff hS hT.1.2.1).mp (h.2 b (mem_cuts.mpr
    ⟨hb, T, hT.mem_nodeSets, F, hr.mem_families, hX, a, ha, hc⟩))

/-- The binary tree of states. -/
private structure StateTree (V : Set ZFSet.{u}) [TransitiveModel V] (E D T₀ F₀ L : ZFSet.{u})
    (T F y a : List Bool → ZFSet.{u}) : Prop where
  root : (promisePoset V).Le (ZFSet.pair (T []) (F [])) (ZFSet.pair T₀ F₀)
  level : ∀ σ : List Bool, Level V E D (zfNat σ.length) (T σ) (F σ) (y σ) (a σ)
  splits : ∀ σ : List Bool, Splits V (T σ) (F σ) (y σ) (T (false :: σ)) (T (true :: σ))
    (F (true :: σ)) (y (true :: σ))
  point : ∀ σ : List Bool, y (false :: σ) = y σ
  family : ∀ σ : List Bool, F (false :: σ) = F σ
  code_mem : L ∈ V
  mem_code : ∀ (n : ℕ) x, ZFSet.pair (zfNat n) x ∈ L ↔
    ∃ σ, σ.length = n ∧ code (T σ) (F σ) (y σ) (a σ) = x

private theorem exists_tree {T₀ F₀ : ZFSet.{u}} (hE : Pool V E D) (hr : ZFSet.pair T₀ F₀ ∈ E) :
    ∃ L T F y a, StateTree V E D T₀ F₀ L T F y a := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  obtain ⟨T', F', y', hy', hl, hray, -⟩ := exists_ray hE hr (empty_mem V)
    (fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim) fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  obtain ⟨s, hs, hsy, -, a', ha', hL⟩ := hray.trim hy' 0 0
  let X := ZFSet.prod (ZFSet.prod (nodeSets V) (families V)) (ZFSet.prod (curves V) E)
  have hX : X ∈ V := prod_mem (prod_mem h₁ h₂) (prod_mem curves_mem hE.mem)
  have hcode {n T F y a} (h : Level V E D n T F y a) (ha : a ∈ E) :
      code T F y a ∈ X ∧ IsState V E D n (code T F y a) := by
    have hp := parts_mem h.ray.cond
    have hc := mem_curves h.mem h.ray.point
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr hp, ZFSet.pair_mem_prod.mpr ⟨hc, ha⟩⟩,
      T, hp.1, F, hp.2, y, hc, a, ha, rfl, h⟩
  have h0 := hcode hL ha'
  obtain ⟨s', hs0, hst, L, hLV, hLi⟩ := exists_doubling hX (definable_step hE.mem hE.req_mem)
    (I := fun n x ↦ IsState V E D (zfNat n) x) h0.1 h0.2 (fun n x _ hx ↦ by
      obtain ⟨T, hT, F, hF, y, hy, a, ha, rfl, h⟩ := hx
      obtain ⟨T₀, a₀, T₁, F₁, y₁, a₁, ha₀, ha₁, hs, hl₀, hl₁⟩ :=
        h.ray.exists_splits hE h.mem (n + 1)
      have hc₀ := hcode hl₀ ha₀
      have hc₁ := hcode hl₁ ha₁
      have hp₀ := parts_mem hl₀.ray.cond
      have hp₁ := parts_mem hl₁.ray.cond
      exact ⟨_, hc₀.1, _, hc₁.1, T, hT, F, hF, y, hy, a, ha, rfl, T₀, hp₀.1, a₀, ha₀, rfl, T₁,
        hp₁.1, F₁, hp₁.2, y₁, mem_curves hl₁.mem hl₁.ray.point, a₁, ha₁, rfl, hs, hc₀.2,
          hc₁.2⟩) fun n x y z _ h ↦ by
      obtain ⟨T, -, F, -, y, -, a, -, -, T₀, -, a₀, -, -, T₁, -, F₁, -, y₁, -, a₁, -, -, -, h⟩ := h
      exact h
  choose T _ F _ y _ a _ he hlev using fun σ ↦ (hst σ).2.1
  have hs' (σ) : Splits V (T σ) (F σ) (y σ) (T (false :: σ)) (T (true :: σ)) (F (true :: σ))
      (y (true :: σ)) ∧ y (false :: σ) = y σ ∧ F (false :: σ) = F σ := by
    obtain ⟨T₁, -, F₁, -, y₁, -, a₁, -, e₁, T₂, -, a₂, -, e₂, T₃, -, F₃, -, y₃, -, a₃, -, e₃, h,
      -⟩ := (hst σ).2.2
    obtain ⟨rfl, rfl, rfl, rfl⟩ := code_inj ((he σ).symm.trans e₁)
    obtain ⟨rfl, h₅, h₆, rfl⟩ := code_inj ((he (false :: σ)).symm.trans e₂)
    obtain ⟨rfl, rfl, rfl, rfl⟩ := code_inj ((he (true :: σ)).symm.trans e₃)
    exact ⟨h, h₆, h₅⟩
  refine ⟨L, T, F, y, a, ?_, hlev, fun σ ↦ ?_, fun σ ↦ ?_, fun σ ↦ ?_, hLV, fun n x ↦ ?_⟩
  · obtain ⟨h₁, h₂, -, -⟩ := code_inj ((he []).symm.trans hs0)
    rw [h₁, h₂]
    exact (cone_le hray.cond (hray.branch s hs hsy)).trans hl
  · exact (hs' σ).1
  · exact (hs' σ).2.1
  · exact (hs' σ).2.2
  · rw [hLi]
    exact exists_congr fun σ ↦ by rw [he σ]

namespace StateTree

private theorem thin {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    (σ : List Bool) : Rows V (F σ) ∧ Thin V (F σ) (T σ) :=
  mem_iff.mp (H.level σ).ray.cond

private theorem cons {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    (b : Bool) (σ : List Bool) : T (b :: σ) ⊆ T σ ∧ F σ ⊆ F (b :: σ) := by
  cases b
  · exact ⟨(H.splits σ).left, H.family σ ▸ fun _ h ↦ h⟩
  · exact ⟨(H.splits σ).right, (H.splits σ).family⟩

private theorem anti {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    (σ τ : List Bool) : T (σ ++ τ) ⊆ T τ ∧ F τ ⊆ F (σ ++ τ) := by
  induction σ with
  | nil => exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩
  | cons b σ ih =>
    have h := H.cons b (σ ++ τ)
    exact ⟨fun _ h' ↦ ih.1 (h.1 h'), fun _ h' ↦ h.2 (ih.2 h')⟩

private theorem apart {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    : ∀ σ τ : List Bool, σ.length = τ.length → σ ≠ τ → Apart (T σ) (T τ)
  | [], [], _, h => (h rfl).elim
  | [], _ :: _, h, _ => by simp at h
  | _ :: _, [], h, _ => by simp at h
  | b :: σ, c :: τ, hl, hn => by
    by_cases he : σ = τ
    · subst he
      obtain ⟨m, hm, h⟩ := (H.splits σ).apart
      cases b <;> cases c
      · exact (hn rfl).elim
      · exact ⟨m, hm, h⟩
      · exact ⟨m, hm, fun v h₁ h₂ ↦ h v h₂ h₁⟩
      · exact (hn rfl).elim
    · obtain ⟨m, hm, h⟩ := apart H σ τ (by simpa using hl) he
      exact ⟨m, hm, fun v h₁ h₂ ↦ h v ((H.cons b σ).1 h₁) ((H.cons c τ).1 h₂)⟩

private theorem extend {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    (σ : List Bool) (k : ℕ) : ∃ τ, τ.length = k + σ.length ∧ y τ = y σ := by
  induction k with
  | zero => exact ⟨σ, by simp, rfl⟩
  | succ k ih =>
    obtain ⟨τ, h, h'⟩ := ih
    exact ⟨false :: τ, by simp [h]; omega, (H.point τ).trans h'⟩

/-- All initial segments of the point of a state lie in a tree of each level. -/
private theorem branch {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    (σ : List Bool) {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (h : t ⊆ y σ) (n : ℕ) :
    ∃ τ, τ.length = n ∧ t ∈ T τ := by
  obtain ⟨τ, hl, hy⟩ := H.extend σ n
  refine ⟨τ.drop σ.length, by simp [hl], ?_⟩
  have := (H.anti (τ.take σ.length) (τ.drop σ.length)).1
  rw [List.take_append_drop] at this
  exact this ((H.level τ).ray.branch t ht (hy ▸ h))

/-- A node of a tree at a high level lies on the points of the state and of its successor. -/
private theorem near {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a)
    (σ : List Bool) {t : ZFSet.{u}} (ht : t ∈ T σ) (hd : dom t ⊆ zfNat σ.length) :
    t ⊆ y σ ∧ t ⊆ y (true :: σ) := by
  have htB := (H.thin σ).2.1.2.1 ht
  obtain ⟨s, hs, hsy, hds, hc⟩ := (H.level σ).stem
  have hts := subset_of_comparable htB hs (hc t ht) fun _ h ↦ hds (hd h)
  refine ⟨fun _ h ↦ hsy (hts h), ?_⟩
  obtain ⟨m, hm, -⟩ := node_isFunc hs
  have hray := (H.level (true :: σ)).ray
  obtain ⟨w, hw, hwy, hdw⟩ := exists_node hray.point m
  exact fun _ h ↦ hwy (subset_of_comparable hs hw
    (hc w ((H.cons true σ).1 (hray.branch w hw hwy))).symm (hm ▸ hdw ▸ fun _ h ↦ h) (hts h))

end StateTree

/-- The tree and the family of the fusion. -/
private structure Fused (V : Set ZFSet.{u}) [TransitiveModel V] (T F : List Bool → ZFSet.{u})
    (S X : ZFSet.{u}) : Prop where
  tree_mem : S ∈ V
  mem_tree : ∀ u, u ∈ S ↔ u ∈ rndBinSeqs.{u} ∧ ∀ n : ℕ, ∃ σ, σ.length = n ∧ u ∈ T σ
  set_mem : X ∈ V
  mem_set : ∀ c, c ∈ X ↔ ∃ σ, c = ZFSet.pair (T σ) (F σ)
  rows : Rows V (cuts V X)

private theorem StateTree.exists_fused {T₀ F₀ L : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a) : ∃ S X, Fused V T F S X := by
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h₃ := curves_mem (V := V)
  have hLV := H.code_mem
  have hp (σ) := parts_mem (H.level σ).ray.cond
  have hy (σ) := mem_curves (H.level σ).mem (H.level σ).ray.point
  have hm (σ : List Bool) : ZFSet.pair (zfNat σ.length) (code (T σ) (F σ) (y σ) (a σ)) ∈ L :=
    (H.mem_code _ _).mpr ⟨σ, rfl, rfl⟩
  have haV (σ) : a σ ∈ V := trans (promisePoset V).P_mem (H.level σ).le.mem_right
  let S := ZFSet.sep (fun u ↦ ∀ n ∈ ZFSet.omega.{u}, ∃ T ∈ nodeSets V, ∃ F ∈ families V,
    ∃ y ∈ curves V, ∃ a ∈ V, ZFSet.pair n (ZFSet.pair (ZFSet.pair T F) (ZFSet.pair y a)) ∈ L ∧
      u ∈ T) rndBinSeqs.{u}
  let W := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ T ∈ nodeSets V, ∃ F ∈ families V,
    z = ZFSet.pair n (ZFSet.pair T F) ∧
      ∃ y ∈ curves V, ∃ a ∈ V, ZFSet.pair n (ZFSet.pair (ZFSet.pair T F) (ZFSet.pair y a)) ∈ L)
    (ZFSet.prod ZFSet.omega (ZFSet.prod (nodeSets V) (families V)))
  let X := ZFSet.sep (fun c ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n c ∈ W)
    (ZFSet.prod (nodeSets V) (families V))
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hW : W ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem h₁ h₂))
  have hX : X ∈ V := sep_mem_of_definable (by zfdef) (prod_mem h₁ h₂)
  have hWi (n : ℕ) (c) : ZFSet.pair (zfNat n) c ∈ W ↔
      ∃ σ : List Bool, σ.length = n ∧ ZFSet.pair (T σ) (F σ) = c := by
    constructor
    · intro h
      obtain ⟨-, m, -, T', -, F', -, he, y', -, a', -, h'⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨σ, hl, he⟩ := (H.mem_code n _).mp h'
      exact ⟨σ, hl, (ZFSet.pair_inj.mp he).1⟩
    · rintro ⟨σ, rfl, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _,
        ZFSet.pair_mem_prod.mpr (hp σ)⟩, _, zfNat_mem_omega _, _, (hp σ).1, _, (hp σ).2, rfl,
          _, hy σ, _, haV σ, hm σ⟩
  have hXi (c) : c ∈ X ↔ ∃ σ, c = ZFSet.pair (T σ) (F σ) := by
    constructor
    · intro h
      obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨σ, -, h⟩ := (hWi n c).mp h
      exact ⟨σ, h.symm⟩
    · rintro ⟨σ, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr (hp σ), _, zfNat_mem_omega _,
        (hWi _ _).mpr ⟨σ, rfl, rfl⟩⟩
  have hc : IsCountableIn V X := countable_of_levels hX hW (fun c hc ↦ by
    obtain ⟨σ, rfl⟩ := (hXi c).mp hc
    exact ⟨_, (hWi _ _).mpr ⟨σ, rfl, rfl⟩⟩) fun n ↦
      ((_root_.List.finite_length_eq Bool n).image fun σ ↦ ZFSet.pair (T σ) (F σ)).subset
        fun c hc ↦ (hWi n c).mp hc
  refine ⟨S, X, sep_mem_of_definable (by zfdef) hbV, fun u ↦ ZFSet.mem_sep.trans
    (and_congr_right fun _ ↦ ⟨fun h n ↦ ?_, fun h n hn ↦ ?_⟩), hX, hXi,
      rows_cuts hX hc fun c hc ↦ ?_⟩
  · obtain ⟨T', -, F', -, y', -, a', -, h, hu⟩ := h _ (zfNat_mem_omega n)
    obtain ⟨σ, hl, he⟩ := (H.mem_code _ _).mp h
    exact ⟨σ, hl, (code_inj he).1 ▸ hu⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨σ, rfl, hu⟩ := h n
    exact ⟨_, (hp σ).1, _, (hp σ).2, _, hy σ, _, haV σ, hm σ, hu⟩
  · obtain ⟨σ, rfl⟩ := (hXi c).mp hc
    exact ⟨_, _, rfl, (H.thin σ).1, (H.thin σ).2.1.2.1, fun t ht s hs hst ↦
      (H.thin σ).2.1.prefix_mem ht (node_fin hs) hst⟩

private theorem StateTree.thin_fused {T₀ F₀ L S X : ZFSet.{u}} {T F y a : List Bool → ZFSet.{u}}
    (H : StateTree V E D T₀ F₀ L T F y a) (hS : Fused V T F S X) : Thin V (cuts V X) S := by
  have hsub : S ⊆ rndBinSeqs.{u} := fun u hu ↦ ((hS.mem_tree u).mp hu).1
  have hbr (σ) {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (h : t ⊆ y σ) : t ∈ S :=
    (hS.mem_tree t).mpr ⟨ht, H.branch σ ht h⟩
  have hpre (v) (hv : v ∈ S) (w) (hw : w ∈ rndBinSeqs.{u}) (hwv : w ⊆ v) : w ∈ S := by
    refine (hS.mem_tree w).mpr ⟨hw, fun n ↦ ?_⟩
    obtain ⟨σ, hl, hσ⟩ := ((hS.mem_tree v).mp hv).2 n
    exact ⟨σ, hl, (H.thin σ).2.1.prefix_mem hσ (node_fin hw) hwv⟩
  have hnear (u) (hu : u ∈ S) (N : ℕ) : ∃ σ : List Bool, N ≤ σ.length ∧ u ⊆ y σ ∧
      u ⊆ y (true :: σ) := by
    obtain ⟨n, hn, -⟩ := node_isFunc (hsub hu)
    obtain ⟨σ, hl, hσ⟩ := ((hS.mem_tree u).mp hu).2 (max n N)
    exact ⟨σ, hl ▸ le_max_right _ _, H.near σ hσ
      (hn ▸ hl ▸ zfNat_subset_iff.mpr (le_max_left _ _))⟩
  have hext (σ) {u s : ZFSet.{u}} (hu : u ∈ rndBinSeqs.{u}) (hs : s ∈ rndBinSeqs.{u})
      (huy : u ⊆ y σ) (hsy : s ⊆ y σ) : ∃ v ∈ S, u ⊆ v ∧ s ⊆ v ∧ v ⊆ y σ := by
    have hyf := isFunction_of_isFunc (H.level σ).ray.point
    rcases node_comparable hyf hu hs huy hsy with h' | h'
    · exact ⟨s, hbr σ hs hsy, h', fun _ h ↦ h, hsy⟩
    · exact ⟨u, hbr σ hu huy, fun _ h ↦ h, h', huy⟩
  refine ⟨⟨hS.tree_mem, hsub, hbr [] empty_mem_rndBinSeqs (ZFSet.empty_subset _), fun v hv w hw h ↦
      hpre v hv w (prefix_mem_rndBinSeqs (hsub hv) hw h) h, fun u hu ↦ ?_⟩, fun b hb u hu ↦ ?_⟩
  · obtain ⟨σ, -, huy, huy'⟩ := hnear u hu 0
    have hp := (H.level σ).ray.point
    have hp' := (H.level (true :: σ)).ray.point
    obtain ⟨s, hs, hsy, hn⟩ : ∃ s ∈ rndBinSeqs.{u}, s ⊆ y σ ∧ ¬s ⊆ y (true :: σ) := by
      by_contra hno
      push Not at hno
      exact (H.splits σ).ne (point_eq hp hp' hno).symm
    obtain ⟨s', hs', hsy', hd⟩ := exists_node hp' (node_isFunc hs).choose
    obtain ⟨v, hv, huv, hsv, hvy⟩ := hext σ (hsub hu) hs huy hsy
    obtain ⟨v', hv', huv', hsv', hvy'⟩ := hext _ (hsub hu) hs' huy' hsy'
    refine split_of_incomparable hpre hsub (hsub hu) hv hv' huv huv'
      (fun h ↦ hn fun _ h' ↦ hvy' (h (hsv h'))) fun hvv ↦ hn ?_
    have h₁ : s' ⊆ y σ := fun _ h ↦ hvy (hvv (hsv' h))
    have h₂ := node_subset (isFunction_of_isFunc hp) hs hsy h₁
      ((node_isFunc hs).choose_spec.1 ▸ hd ▸ fun _ h ↦ h)
    exact fun _ h ↦ hsy' (h₂ h)
  · by_contra hno
    push Not at hno
    obtain ⟨-, T', -, F', -, hX, c, hc, hcut⟩ := mem_cuts.mp hb
    obtain ⟨τ, hτ⟩ := (hS.mem_set _).mp hX
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hτ
    obtain ⟨σ, hl, huy, huy'⟩ := hnear u hu τ.length
    have key (ρ) (h : u ⊆ y ρ) : Branch c (y ρ) ∧ Branch (T τ) (y ρ) := by
      have h' (t) (ht : t ∈ rndBinSeqs.{u}) (hty : t ⊆ y ρ) : t ∈ c ∧ t ∈ T τ := by
        obtain ⟨v, hv, huv, htv, -⟩ := hext ρ (hsub hu) ht h hty
        have hvc := (hcut v (hsub hv)).mp (hno v hv huv)
        exact ⟨(H.thin τ).1.pre c hc v hvc.1 t ht htv,
          (H.thin τ).2.1.prefix_mem hvc.2 (node_fin ht) htv⟩
      exact ⟨fun t ht hty ↦ (h' t ht hty).1, fun t ht hty ↦ (h' t ht hty).2⟩
    obtain ⟨ρ, τ', rfl, hl'⟩ : ∃ ρ τ' : List Bool, ρ ++ τ' = σ ∧ τ'.length = τ.length :=
      ⟨_, _, List.take_append_drop (σ.length - τ.length) σ, by simp; omega⟩
    by_cases he : τ' = τ
    · subst he
      exact (H.splits _).avoid c ((H.anti ρ τ').2 hc) (key _ huy).1 (key _ huy').1
    · obtain ⟨m, hm, h⟩ := H.apart τ' τ hl' he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨t, ht, hty, hd⟩ := exists_node (H.level (ρ ++ τ')).ray.point (m + 1)
      have := h t ((H.anti ρ τ').1 ((H.level _).ray.branch t ht hty)) ((key _ huy).2 t ht hty)
      rw [hd] at this
      exact absurd (zfNat_subset_iff.mp this) (by omega)

/-- **Fusion.** Below any member of the pool there is a condition `q` such that, for each `n`, at
most `2 ^ n` members of the pool satisfying the `n`-th requirement are predense below `q`. -/
theorem exists_fusion {T F : ZFSet.{u}} (hE : Pool V E D) (hr : ZFSet.pair T F ∈ E) :
    ∃ q, (promisePoset V).Le q (ZFSet.pair T F) ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      Set.encard {a | ZFSet.pair (zfNat n) a ∈ A} ≤ 2 ^ n ∧
      ∀ p, (promisePoset V).Le p q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧
        (promisePoset V).Compat p a := by
  obtain ⟨L, Tr, Fr, y, a, H⟩ := exists_tree hE hr
  obtain ⟨S, X, hS⟩ := H.exists_fused
  have ht := H.thin_fused hS
  have hXm (σ) : ZFSet.pair (Tr σ) (Fr σ) ∈ X := (hS.mem_set _).mpr ⟨σ, rfl⟩
  have hdown (σ) {W : ZFSet.{u}} (hW : W ⊆ Tr σ) (h : Thin V (cuts V X) W) : Thin V (Fr σ) W :=
    Thin.of_cuts (hXm σ) (H.thin σ).1 (H.thin σ).2 hW h
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h₃ := curves_mem (V := V)
  have hLV := H.code_mem
  have hDV := hE.req_mem
  let A := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ V, z = ZFSet.pair n a ∧
    ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V,
      ZFSet.pair n (ZFSet.pair (ZFSet.pair T F) (ZFSet.pair y a)) ∈ L) D
  have hA (n : ℕ) (b) : ZFSet.pair (zfNat n) b ∈ A ↔ ∃ σ : List Bool, σ.length = n ∧ a σ = b := by
    constructor
    · intro h
      obtain ⟨-, m, -, a', -, he, T', -, F', -, y', -, h'⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨σ, hl, he⟩ := (H.mem_code _ _).mp h'
      exact ⟨σ, hl, (code_inj he).2.2.2⟩
    · rintro ⟨σ, rfl, rfl⟩
      have hp := parts_mem (H.level σ).ray.cond
      exact ZFSet.mem_sep.mpr ⟨(H.level σ).req, _, zfNat_mem_omega _, _,
        trans (promisePoset V).P_mem (H.level σ).le.mem_right, rfl, _, hp.1, _, hp.2, _,
          mem_curves (H.level σ).mem (H.level σ).ray.point, (H.mem_code _ _).mpr ⟨σ, rfl, rfl⟩⟩
  have hST : S ⊆ Tr [] := fun u hu ↦ by
    obtain ⟨σ, hl, h⟩ := ((hS.mem_tree u).mp hu).2 0
    exact List.length_eq_zero_iff.mp hl ▸ h
  refine ⟨ZFSet.pair S (cuts V X), .trans (le_iff.mpr ⟨⟨hS.rows, ht⟩, H.thin [], hST, fun W hW h ↦
    hdown [] (fun _ h ↦ hST (hW h)) h⟩) H.root, A, sep_mem_of_definable (by zfdef) hDV,
      ZFSet.sep_subset, fun n ↦ ⟨?_, fun p hp ↦ ?_⟩⟩
  · have hs : {b | ZFSet.pair (zfNat n) b ∈ A} ⊆ a '' {σ | σ.length = n} := fun b hb ↦
      (hA n b).mp hb
    refine (Set.encard_le_encard hs).trans ((Set.encard_image_le _ _).trans ?_)
    have : {σ : List Bool | σ.length = n}.encard = 2 ^ n := by
      have h := card_vector (α := Bool) n
      rw [Fintype.card_bool] at h
      change ENat.card (List.Vector Bool n) = _
      rw [ENat.card_eq_coe_fintype_card, h]
      norm_cast
    exact this.le
  · obtain ⟨W, G, rfl⟩ := exists_pair hp.mem_left
    obtain ⟨⟨hG, hW⟩, -, hWS, hb⟩ := le_iff.mp hp
    obtain ⟨T', ⟨σ, hl, rfl⟩, u, hu, hs⟩ := exists_cone hW.1
      ((_root_.List.finite_length_eq Bool n).image Tr) (by
        rintro _ ⟨σ, -, rfl⟩ v hv w hw h
        exact (H.thin σ).2.1.prefix_mem hv (node_fin hw) h) fun u hu ↦ by
        obtain ⟨σ, hl, h⟩ := ((hS.mem_tree u).mp (hWS hu)).2 n
        exact ⟨_, ⟨σ, hl, rfl⟩, h⟩
    have hc := cone_le hp.mem_left hu
    obtain ⟨r, hr, hr₁, hr₂⟩ := compat_of_thin hc.mem_left (H.level σ).ray.cond hs
      (hdown σ hs (hb _ ZFSet.sep_subset (hW.subtree hu)))
    exact ⟨a σ, (hA n _).mpr ⟨σ, hl, rfl⟩, r, hr, hr₁.trans hc, hr₂.trans (H.level σ).le⟩

end TopologyByExample.Forcing.PartitionPromise
