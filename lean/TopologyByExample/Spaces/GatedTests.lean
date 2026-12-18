/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedMarkers
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UrysohnsLemma

/-!
# Testing convergent sequences by countable projections

Countably many separating coordinates detect a moving subsequence. On their
product, thin the sequence and choose continuous bumps in disjoint annuli
about the limit. The list of coordinates, bumps and auxiliary values admits
a single real code. Alternating constraints on that coordinate prevent the
subsequence from converging in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.Gated

private abbrev Cube := ℕ → I

private def Compatible (b : ℕ → C(Cube, I)) : Prop :=
  ∀ n m : ℕ, n ≠ m → ∀ z : Cube, (b n z : ℝ) + (b m z : ℝ) ≤ 1

private theorem bumps (u : ℕ → Cube) (z : Cube) (ht : Tendsto u atTop (𝓝 z))
    (hne : ∀ n, u n ≠ z) :
    ∃ (k : ℕ → ℕ) (b : ℕ → C(Cube, I)), StrictMono k ∧ Compatible b ∧
      ∀ n, b n (u (k n)) = 1 := by
  let := metrizableSpaceMetric Cube
  let d (n : ℕ) := dist (u n) z
  have hp (n) : 0 < d n := dist_pos.mpr (hne n)
  have hd : Tendsto d atTop (𝓝 0) := by
    simpa only [dist_self] using ht.dist (tendsto_const_nhds (x := z))
  choose next hlt hsmall using fun i ↦
    ((eventually_gt_atTop i).and (hd.eventually (gt_mem_nhds (div_pos (hp i)
      (show (0 : ℝ) < 4 by norm_num))))).exists
  let k : ℕ → ℕ := Nat.rec 0 (fun _ ↦ next)
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun n ↦ hlt (k n)
  have ha : Antitone (d ∘ k) := antitone_nat_of_succ_le fun i ↦ by
    change d (next (k i)) ≤ d (k i)
    linarith [hsmall (k i), hp (k i)]
  let A (n : ℕ) := (fun y ↦ dist y z) ⁻¹' Ioo (d (k n) / 2) (2 * d (k n))
  have ho (n) : IsOpen (A n) := isOpen_Ioo.preimage (continuous_id.dist continuous_const)
  have hu (n) : u (k n) ∈ A n := by
    change d (k n) / 2 < d (k n) ∧ d (k n) < 2 * d (k n)
    constructor <;> linarith [hp (k n)]
  have dis (n m : ℕ) (h : n < m) (x : Cube) (hx : x ∈ A n) (hy : x ∈ A m) : False := by
    have he : d (k m) ≤ d (next (k n)) := ha (Nat.succ_le_of_lt h)
    have h1 : d (k n) / 2 < dist x z := hx.1
    have h2 : dist x z < 2 * d (k m) := hy.2
    linarith [hsmall (k n)]
  choose f hf hg hi using fun n ↦ exists_continuous_zero_one_of_isClosed
    (ho n).isClosed_compl (isClosed_singleton (x := u (k n)))
    (Set.disjoint_singleton_right.mpr (not_not.mpr (hu n)))
  let b (n) : C(Cube, I) := ⟨fun x ↦ ⟨f n x,hi n x⟩,(f n).continuous.subtype_mk _⟩
  refine ⟨k,b,hm,?_,fun n ↦ Subtype.ext (hg n (mem_singleton _))⟩
  intro n m h x
  change f n x + f m x ≤ 1
  by_cases hx : x ∈ A n
  · have hy : x ∉ A m := by
      intro hy
      rcases h.lt_or_gt with h|h
      · exact dis n m h x hx hy
      · exact dis m n h x hy hx
    rw [show f m x = 0 from hf m hy, add_zero]
    exact (hi n x).2
  · rw [show f n x = 0 from hf n hx, zero_add]
    exact (hi m x).2

private abbrev Code := {c : (ℕ → ℝ) × (ℕ → C(Cube, I)) × (ℕ → Cube) //
    Compatible c.2.1 ∧ ∃ y, Tendsto c.2.2 atTop (𝓝 y)}

private theorem codes : ∃ e : ℝ → Code, Function.Surjective e := by
  let : Nonempty Code := ⟨⟨(fun _ ↦ 0, fun _ ↦ 0, fun _ ↦ 0),
    (by intro n m _ z; simp), 0, tendsto_const_nhds⟩⟩
  have hc : #Cube = 𝔠 := by
    unfold Cube
    rw [← power_def, mk_unitInterval, mk_nat, continuum_power_aleph0]
  let a (g : C(Cube, I)) (n : ℕ) := g (denseSeq Cube n)
  have ha : Function.Injective a := by
    intro g f h
    apply DFunLike.coe_injective
    exact (denseRange_denseSeq Cube).equalizer g.continuous f.continuous h
  let enc (c : Code) : (ℕ → ℝ) × (ℕ → Cube) × (ℕ → Cube) :=
    (c.val.1, a ∘ c.val.2.1, c.val.2.2)
  have he : Function.Injective enc := by
    rintro ⟨⟨r,b,s⟩,_⟩ ⟨⟨t,g,u⟩,_⟩ h
    simp only [enc, Prod.mk.injEq] at h
    obtain ⟨rfl,h,rfl⟩ := h
    have e : b = g := funext fun n ↦ ha (congrFun h n)
    subst b
    rfl
  have hs : #Code ≤ #ℝ := (mk_le_of_injective he).trans_eq (by
    have hr : #(ℕ → ℝ) = 𝔠 := by rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]
    have ht : #(ℕ → Cube) = 𝔠 := by rw [← power_def, hc, mk_nat, continuum_power_aleph0]
    simp only [mk_prod, lift_id, hr, ht, mk_real, continuum_mul_self])
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hs
  obtain ⟨g,hg⟩ := f.injective.hasLeftInverse
  exact ⟨g, hg.surjective⟩

variable {X : Type} [TopologicalSpace X]

private def project (f : ℝ → C(X, I)) (r : ℕ → ℝ) : C(X, Cube) :=
  ⟨fun x n ↦ f (r n) x, continuous_pi fun n ↦ (f (r n)).continuous⟩

private def test (f : ℝ → C(X, I)) (c : Code) (n : ℕ) : C(X, I) :=
  (c.val.2.1 n).comp (project f c.val.1)

private theorem detect (f : ℝ → C(X, I)) (hf : ∀ x y, (∀ i, f i x = f i y) → x = y)
    (e : ℝ → Code) (he : Function.Surjective e)
    (v : ℕ → X) (y : X) (hv : Tendsto v atTop (𝓝 y))
    (s : ℕ → Cube) (z : Cube) (hs : Tendsto s atTop (𝓝 z))
    (hne : ∃ᶠ n in atTop, v n ≠ y) :
    ∃ (j : ℝ) (u : ℕ → ℕ), Tendsto u atTop atTop ∧
      ∀ n, test f (e j) n (v (u n)) = 1 ∧ (e j).val.2.2 n = s (u n) := by
  obtain ⟨a,ha,hn⟩ := subseq_forall_of_frequently (x := id) (p := fun n ↦ v n ≠ y)
    tendsto_id hne
  choose r hr using fun i ↦ not_forall.mp (mt (hf (v (a i)) y) (hn i))
  let π := project f r
  have ht : Tendsto (π ∘ v ∘ a) atTop (𝓝 (π y)) :=
    (π.continuous.tendsto y).comp (hv.comp ha)
  obtain ⟨k,b,hk,hb,hb'⟩ := bumps _ _ ht fun n h ↦ hr n (congrFun h n)
  let c : Code := ⟨(r,b,s ∘ a ∘ k),hb,z,hs.comp (ha.comp hk.tendsto_atTop)⟩
  obtain ⟨j,hj⟩ := he c
  refine ⟨j,a ∘ k,ha.comp hk.tendsto_atTop,fun n ↦ ?_⟩
  rw [hj]
  exact ⟨hb' n,rfl⟩

private def constraints (f : ℝ → C(X, I)) (e : ℝ → Code) (G : Gates ℝ) : Tests X ℝ where
  G := G
  lo j n := if n % 2 = 0 then test f (e j) n else 0
  hi j n := if n % 2 = 0 then 0 else test f (e j) n
  compat j n m x := by
    split
    next hn =>
      split
      · simpa using (test f (e j) n x).property.2
      next hm =>
        exact (e j).property.1 n m (by omega) (project f (e j).val.1 x)
    split
    · simp
    · simpa using (test f (e j) m x).property.2

private theorem constant_projection (f : ℝ → C(X, I))
    (hf : ∀ x y, (∀ i, f i x = f i y) → x = y)
    (e : ℝ → Code) (he : Function.Surjective e) (G : Gates ℝ)
    (hg : ∀ j n, G.g j n ((e j).val.2.2 n) = 1)
    (v : ℕ → (constraints f e G).space) (y : (constraints f e G).space)
    (ht : Tendsto v atTop (𝓝 y)) : ∀ᶠ n in atTop, (v n).val.1.1 = y.val.1.1 := by
  by_contra hn
  have ht' := (continuous_subtypeVal.tendsto y).comp ht
  obtain ⟨j,u,hu,hk⟩ := detect f hf e he (fun n ↦ (v n).val.1.1) y.val.1.1 ht'.fst_nhds.fst_nhds
    (fun n ↦ (v n).val.1.2) y.val.1.2 ht'.fst_nhds.snd_nhds (show ∃ᶠ n in atTop,
      (v n).val.1.1 ≠ y.val.1.1 from not_eventually.mp hn)
  let a (n : ℕ) : ℝ := ((v (u n)).val.2 j : ℝ)
  have lim : Tendsto a atTop (𝓝 (y.val.2 j : ℝ)) :=
    (continuous_subtypeVal.tendsto _).comp
      (((continuous_apply j).tendsto _).comp (ht'.snd_nhds.comp hu))
  have eqn (n : ℕ) : a n = if n % 2 = 0 then 1 else 0 := by
    obtain ⟨htest,hs⟩ := hk n
    have hm : G.g j n ((v (u n)).val.1.2) = 1 := hs ▸ hg j n
    have bounds : 0 ≤ a n ∧ a n ≤ 1 := ((v (u n)).val.2 j).property
    split
    next hn =>
      have h := ((v (u n)).property j n).1
      refine le_antisymm bounds.2 ?_
      simpa [constraints,hn,htest,hm,a] using h
    next hn =>
      have h := ((v (u n)).property j n).2
      refine le_antisymm ?_ bounds.1
      simpa [constraints,hn,htest,hm,a] using h
  have heven : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n; omega) tendsto_id
  have hodd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n + 1; omega) tendsto_id
  have h1 : (y.val.2 j : ℝ) = 1 := tendsto_nhds_unique_of_eventuallyEq
    (lim.comp heven) tendsto_const_nhds (Eventually.of_forall fun n ↦ by simp [eqn])
  have h0 : (y.val.2 j : ℝ) = 0 := tendsto_nhds_unique_of_eventuallyEq
    (lim.comp hodd) tendsto_const_nhds (Eventually.of_forall fun n ↦ by
      rw [Function.comp_apply,eqn,ite_eq_right (by omega)])
  exact one_ne_zero (h1.symm.trans h0)

/-- A family of tests forcing every convergent sequence to project to an
eventually constant sequence in the original space. -/
theorem makeTests {X : Type} [TopologicalSpace X] (h : Small X) :
    ∃ T : Tests X ℝ, ∀ v : ℕ → T.space, ∀ y : T.space, Tendsto v atTop (𝓝 y) →
      ∀ᶠ n in atTop, (v n).val.1.1 = y.val.1.1 := by
  obtain ⟨f,hf⟩ := h
  obtain ⟨e,he⟩ := codes
  obtain ⟨G,hg⟩ := makeGates (Function.Embedding.refl ℝ) (fun j ↦ (e j).val.2.2)
    (fun j ↦ (e j).property.2)
  exact ⟨constraints f e G,constant_projection f hf e he G hg⟩


private theorem thin (f : ℝ → C(X, I))
    (hf : ∀ x y, (∀ i, f i x = f i y) → x = y)
    (v : ℕ → X) (hv : Function.Injective v) (s : ℕ → Cube) :
    ∃ (r : ℕ → ℝ) (k : ℕ → ℕ) (b : ℕ → C(Cube, I)) (y : Cube),
      Function.Injective k ∧ Compatible b ∧ Tendsto (s ∘ k) atTop (𝓝 y) ∧
        ∀ n, b n (project f r (v (k n))) = 1 := by
  classical
  have hp (i j : ℕ) : ∃ t, f t (v i) = f t (v j) → i = j := by
    by_contra! h
    exact (h 0).2 (hv (hf _ _ fun t ↦ (h t).1))
  choose a ha using hp
  let r (n : ℕ) := a (Nat.unpair n).1 (Nat.unpair n).2
  let u := project f r ∘ v
  have hi : Function.Injective u := by
    intro i j h
    apply ha i j
    simpa only [u, Function.comp_apply,project,ContinuousMap.coe_mk,r,Nat.unpair_pair]
      using congrFun h (Nat.pair i j)
  obtain ⟨⟨z,y⟩,m,hm,h⟩ := CompactSpace.tendsto_subseq (fun n ↦ (u n,s n))
  have ht : Tendsto (u ∘ m) atTop (𝓝 z) := h.fst_nhds
  have hs : Tendsto (s ∘ m) atTop (𝓝 y) := h.snd_nhds
  have he : ∀ᶠ n in atTop, (u ∘ m) n ≠ z := by
    rw [← Nat.cofinite_eq_atTop]
    exact mem_cofinite.mpr (((finite_singleton z).preimage
      (hi.comp hm.injective).injOn).subset fun _ h ↦ not_not.mp h)
  obtain ⟨N,hN⟩ := eventually_atTop.1 he
  let l (n : ℕ) := n + N
  obtain ⟨k,b,hk,hb,hw⟩ := bumps _ _ (ht.comp (tendsto_add_atTop_nat N))
    (fun n ↦ hN (n + N) (Nat.le_add_left _ _))
  have hl : Function.Injective l := fun _ _ e ↦ Nat.add_right_cancel e
  exact ⟨r,m ∘ l ∘ k,b,y,hm.injective.comp (hl.comp hk.injective),hb,
    hs.comp ((tendsto_add_atTop_nat N).comp hk.tendsto_atTop),hw⟩

private theorem colour (f : ℝ → C(X, I))
    (hf : ∀ x y, (∀ i, f i x = f i y) → x = y)
    (e : ℝ → Code) (he : Function.Surjective e) (G : Gates ℝ)
    (hg : ∀ j n, G.g j n ((e j).val.2.2 n) = 1)
    (v : ℕ → (constraints f e G).space) (hv : Function.Injective (fun n ↦ (v n).val.1.1)) :
    ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C((constraints f e G).space, I),
      ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0) := by
  classical
  obtain ⟨r,k,b,y,hk,hb,hs,hw⟩ := thin f hf _ hv (fun n ↦ (v n).val.1.2)
  refine ⟨k,hk,fun S ↦ ?_⟩
  let m (n : ℕ) := if n ∈ S then 2*n else 2*n+1
  have hm (n : ℕ) : m n / 2 = n := by unfold m; split <;> omega
  let d (l : ℕ) : C(Cube, I) := if m (l / 2) = l then b (l / 2) else 0
  have hd : Compatible d := by
    intro i j h z
    unfold d
    split
    next hi =>
      split
      next hj =>
        exact hb _ _ (fun e ↦ h (hi.symm.trans ((congrArg m e).trans hj))) z
      · simpa using (b (i / 2) z).property.2
    split
    · simpa using (b (j / 2) z).property.2
    · simp
  have ht : Tendsto (fun n : ℕ ↦ n / 2) atTop atTop :=
    tendsto_atTop.2 fun n ↦ (eventually_ge_atTop (2*n)).mono fun l hl ↦ by omega
  let c : Code := ⟨(r,d,fun i ↦ (v (k (i / 2))).val.1.2),hd,y,hs.comp ht⟩
  obtain ⟨j,hj⟩ := he c
  let g : C((constraints f e G).space, I) := ⟨fun z ↦ z.val.2 j,
    (continuous_apply j).comp continuous_subtypeVal.snd⟩
  refine ⟨g,fun n ↦ ?_⟩
  have htest : test f (e j) (m n) (v (k n)).val.1.1 = 1 := by
    rw [hj]
    change d (m n) (project f r (v (k n)).val.1.1) = 1
    simpa only [d,hm,ite_true] using hw n
  have hm' : G.g j (m n) (v (k n)).val.1.2 = 1 := by
    have h := hg j (m n)
    rw [hj] at h
    simpa only [c,hm] using h
  constructor
  · intro hn
    have hl : m n % 2 = 0 := by simp [m,hn]
    have h := ((v (k n)).property j (m n)).1
    apply Subtype.ext
    refine le_antisymm (g (v (k n))).property.2 ?_
    change (1 : ℝ) ≤ ((v (k n)).val.2 j : ℝ)
    simpa [constraints,hl,htest,hm'] using h
  · intro hn
    have hl : m n % 2 ≠ 0 := by unfold m; rw [ite_eq_right hn]; omega
    have h := ((v (k n)).property j (m n)).2
    apply Subtype.ext
    refine le_antisymm ?_ (g (v (k n))).property.1
    change ((v (k n)).val.2 j : ℝ) ≤ 0
    simpa [constraints,hl,htest,hm'] using h

/-- The same tests that force convergent sequences to become constant under
projection allow arbitrary binary colourings on a subsequence whenever
the projected terms are distinct. -/
theorem makeTestsStrong {X : Type} [TopologicalSpace X] (h : Small X) :
    ∃ T : Tests X ℝ,
      (∀ v : ℕ → T.space, ∀ y : T.space, Tendsto v atTop (𝓝 y) →
        ∀ᶠ n in atTop, (v n).val.1.1 = y.val.1.1) ∧
      ∀ v : ℕ → T.space, Function.Injective (fun n ↦ (v n).val.1.1) →
        ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(T.space, I),
          ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0) := by
  obtain ⟨f,hf⟩ := h
  obtain ⟨e,he⟩ := codes
  obtain ⟨G,hg⟩ := makeGates (Function.Embedding.refl ℝ) (fun j ↦ (e j).val.2.2)
    (fun j ↦ (e j).property.2)
  exact ⟨constraints f e G,constant_projection f hf e he G hg,colour f hf e he G hg⟩

end TopologyByExample.Gated
