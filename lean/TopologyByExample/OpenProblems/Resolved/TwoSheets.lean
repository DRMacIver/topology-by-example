/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Countable i-weight does not lift along actions of the two-element group

The space `X` has two isolated points `(t, 0)` and `(t, 1)` for each node `t` of the binary tree
and two points `(x, 0)` and `(x, 1)` for each branch `x`. Along the branch `x` the two sequences of
isolated points are crossed by a sequence of signs that depends on `x`, and the two resulting
sequences converge to the two points of `x`. The group of order two exchanges the two points of
each pair. The orbit space is the tree with its branches, which has a coarser compact metrizable
topology. The signs are chosen by a diagonal argument against all countable families of
two-valued functions on the tree, so `X` has no continuous injection into a second-countable
Hausdorff space. This answers TBE-OP-2360, which comes from *Topological Groups and Related
Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TwoSheets

open ArhangelskiiTkachenkoGroups2

private abbrev Branch : Type := ℕ → Bool

/-- Nodes and branches of the binary tree. -/
private abbrev Base : Type := List Bool ⊕ Branch

/-- The initial segment of length `n` of a branch. -/
private def rst (x : Branch) (n : ℕ) : List Bool := (List.range n).map x

/-- The sign at the place `n` of the branch `x`. -/
private def sgn (x : Branch) (n : ℕ) : Bool := x (Encodable.encode ((Nat.unpair n).1, rst x n))

/-- The space with two sheets over the tree. -/
private def X : Type := Base × Bool

/-- The point of the sheet over the place `n` of `x` that is close to the point `(x, e)`. -/
private def near (x : Branch) (e : Bool) (n : ℕ) : X := (.inl (rst x n), e ^^ sgn x n)

private instance : TopologicalSpace X where
  IsOpen U := ∀ x e, ((.inr x, e) : X) ∈ U → ∀ᶠ n in atTop, near x e n ∈ U
  isOpen_univ _ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter U V hU hV x e h := (hU x e h.1).and (hV x e h.2)
  isOpen_sUnion S hS x e := by
    rintro ⟨U, hU, h⟩
    exact (hS U hU x e h).mono fun n hn ↦ ⟨U, hU, hn⟩

private theorem isOpen_iff {U : Set X} :
    IsOpen U ↔ ∀ x e, ((.inr x, e) : X) ∈ U → ∀ᶠ n in atTop, near x e n ∈ U := Iff.rfl

private theorem tendsto_near (x : Branch) (e : Bool) :
    Tendsto (near x e) atTop (𝓝 ((.inr x, e) : X)) :=
  tendsto_nhds.2 fun _ hU h ↦ hU x e h

private theorem continuous_iff {Y : Type} [TopologicalSpace Y] {f : X → Y}
    (h : ∀ x e, Tendsto (fun n ↦ f (near x e n)) atTop (𝓝 (f (.inr x, e)))) : Continuous f :=
  ⟨fun _ hV x e hx ↦ h x e (hV.mem_nhds hx)⟩

private theorem length_rst (x : Branch) (n : ℕ) : (rst x n).length = n := by simp [rst]

private theorem eventually_ne {x y : Branch} (h : x ≠ y) :
    ∀ᶠ n in atTop, ∀ k, rst x n ≠ rst y k := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  filter_upwards [eventually_gt_atTop i] with n hn k hk
  have h1 : n = k := by simpa [length_rst] using congrArg List.length hk
  subst h1
  exact hi (by simpa [rst, hn] using congrArg (fun l : List Bool ↦ l[i]?) hk)

private theorem isClopen_node (t : List Bool) (e : Bool) : IsClopen ({(.inl t, e)} : Set X) := by
  constructor
  · refine ⟨fun x e' _ ↦ ?_⟩
    filter_upwards [eventually_gt_atTop t.length] with n hn h
    have h1 : rst x n = t := Sum.inl_injective (congrArg Prod.fst h)
    exact hn.ne (by rw [← h1, length_rst])
  · exact fun x e' h ↦ (Sum.inr_ne_inl (congrArg Prod.fst h)).elim

/-- The basic neighbourhoods of the points over a branch. -/
private def nbhd (x : Branch) (e : Bool) (m : ℕ) : Set X := insert (.inr x, e) (near x e '' Ici m)

private theorem isClopen_nbhd (x : Branch) (e : Bool) (m : ℕ) : IsClopen (nbhd x e m) := by
  constructor
  · refine ⟨fun y e' hy ↦ ?_⟩
    by_cases hxy : y = x
    · subst hxy
      have he : e' ≠ e := fun h ↦ hy (Or.inl (by rw [h]))
      refine Eventually.of_forall fun n hn ↦ ?_
      rcases hn with h | ⟨k, -, h⟩
      · exact Sum.inl_ne_inr (congrArg Prod.fst h)
      · have h1 : rst y k = rst y n := Sum.inl_injective (congrArg Prod.fst h)
        have h2 : k = n := by simpa [length_rst] using congrArg List.length h1
        subst h2
        have h3 : (e ^^ sgn y k) = (e' ^^ sgn y k) := congrArg Prod.snd h
        exact he (Bool.xor_left_inj.1 h3).symm
    · filter_upwards [eventually_ne hxy] with n hn h
      rcases h with h | ⟨k, -, h⟩
      · exact Sum.inl_ne_inr (congrArg Prod.fst h)
      · exact hn k (Sum.inl_injective (congrArg Prod.fst h)).symm
  · rintro y e' (h | ⟨k, -, h⟩)
    · have h1 : y = x := Sum.inr_injective (congrArg Prod.fst h)
      have h2 : e' = e := congrArg Prod.snd h
      subst h1 h2
      filter_upwards [eventually_ge_atTop m] with n hn
      exact Or.inr ⟨n, hn, rfl⟩
    · exact (Sum.inl_ne_inr (congrArg Prod.fst h)).elim

private instance : ZeroDimensionalSpace X := by
  refine .of_isTopologicalBasis (fun s hs ↦ hs)
    (isTopologicalBasis_of_isOpen_of_nhds (s := {s : Set X | IsClopen s}) (fun s hs ↦ hs.isOpen) ?_)
  rintro ⟨t | x, e⟩ U hp hU
  · exact ⟨_, isClopen_node t e, rfl, singleton_subset_iff.2 hp⟩
  · obtain ⟨m, hm⟩ := eventually_atTop.1 (hU x e hp)
    refine ⟨_, isClopen_nbhd x e m, Or.inl rfl, ?_⟩
    rintro _ (rfl | ⟨n, hn, rfl⟩)
    · exact hp
    · exact hm n hn

private instance : T1Space X := by
  refine ⟨?_⟩
  rintro ⟨t | x, e⟩
  · exact (isClopen_node t e).isClosed
  · refine ⟨fun y e' _ ↦ Eventually.of_forall fun n h ↦ ?_⟩
    exact Sum.inl_ne_inr (congrArg Prod.fst h)

private instance : T35Space X := inferInstance

/-! ### The action -/

private abbrev C2 : Type := Multiplicative (ZMod 2)

private def flip (p : X) : X := (p.1, !p.2)

private theorem flip_flip (p : X) : flip (flip p) = p :=
  Prod.ext rfl (Bool.not_not _)

private theorem flip_near (x : Branch) (e : Bool) (n : ℕ) : flip (near x e n) = near x (!e) n := by
  change ((_, !(e ^^ sgn x n)) : X) = (_, (!e) ^^ sgn x n)
  rw [Bool.not_xor]
  rfl

private theorem continuous_flip : Continuous flip := continuous_iff fun x e ↦ by
  simp only [flip_near]
  exact tendsto_near x _

private def act (g : C2) (p : X) : X := if g = 1 then p else flip p

private def u : C2 := Multiplicative.ofAdd 1

private theorem c2_cases (g : C2) : g = 1 ∨ g = u := by revert g; decide

private theorem u_ne_one : u ≠ 1 := by decide

private theorem isGAction_act : IsGAction act := by
  refine ⟨continuous_prod_of_discrete_left.2 fun g ↦ ?_, fun x ↦ by simp [act], fun g h x ↦ ?_⟩
  · by_cases hg : g = 1
    · simp only [act, hg, ite_true]; exact continuous_id
    · simpa [act, hg] using continuous_flip
  · have huu : u * u = 1 := by decide
    rcases c2_cases g with rfl | rfl <;> rcases c2_cases h with rfl | rfl <;>
      simp [act, u_ne_one, huu, flip_flip]

/-- The orbit space. -/
private def Q : Type := Base

private def orb (p : X) : Q := p.1

private instance : TopologicalSpace Q := .coinduced orb inferInstance

private theorem isQuotientMap_orb : IsQuotientMap orb := ⟨⟨rfl⟩, fun q ↦ ⟨(q, true), rfl⟩⟩

private theorem orb_eq_iff (p q : X) : orb p = orb q ↔ ∃ g : C2, act g p = q := by
  constructor
  · intro h
    by_cases he : p.2 = q.2
    · exact ⟨1, by simp only [act, ite_true]; exact Prod.ext h he⟩
    · refine ⟨u, ?_⟩
      simp only [act, u_ne_one, ite_false]
      exact Prod.ext h (by
        change (!p.2) = q.2
        cases h1 : p.2 <;> cases h2 : q.2 <;> simp_all)
  · rintro ⟨g, rfl⟩
    unfold act
    split <;> rfl

/-- The coarser topology of the orbit space. -/
private def code : Q → ℕ → ℕ
  | .inl t => fun k ↦ (t[k]?.map Bool.toNat).getD 2
  | .inr x => fun k ↦ (x k).toNat

private theorem code_injective : Injective code := by
  have hlt : ∀ b : Bool, b.toNat ≠ 2 := by decide
  have hinj : ∀ a b : Bool, a.toNat = b.toNat → a = b := by decide
  have key : ∀ (t : List Bool) (x : Branch), code (.inl t) ≠ code (.inr x) := fun t x h ↦ by
    have := congrFun h t.length
    simp only [code, le_refl, List.getElem?_eq_none, Option.map_none, Option.getD_none] at this
    exact hlt _ this.symm
  rintro (t | x) (s | y) h
  · refine congrArg Sum.inl (List.ext_getElem? fun k ↦ ?_)
    have h1 : (t[k]?.map Bool.toNat).getD 2 = (s[k]?.map Bool.toNat).getD 2 := congrFun h k
    cases h2 : t[k]? <;> cases h3 : s[k]? <;> simp only [h2, h3, Option.map_none, Option.map_some,
      Option.getD_none, Option.getD_some] at h1
    · rfl
    · exact (hlt _ h1.symm).elim
    · exact (hlt _ h1).elim
    · rw [hinj _ _ h1]
  · exact (key _ _ h).elim
  · exact (key _ _ h.symm).elim
  · exact congrArg Sum.inr (funext fun k ↦ hinj _ _ (congrFun h k))

private theorem continuous_code : Continuous code := by
  refine isQuotientMap_orb.continuous_iff.2 (continuous_iff fun x e ↦ tendsto_pi_nhds.2 fun k ↦ ?_)
  refine tendsto_nhds_of_eventually_eq ?_
  filter_upwards [eventually_gt_atTop k] with n hn
  change ((rst x n)[k]?.map Bool.toNat).getD 2 = (x k).toNat
  simp [rst, hn]

private theorem iweight_orbit : HasCountableIWeight Q :=
  ⟨range code, inferInstance, rangeFactorization code, inferInstance, inferInstance,
    continuous_code.subtype_mk _, fun _ _ h ↦ code_injective (congrArg Subtype.val h),
    rangeFactorization_surjective⟩

private theorem not_iweight : ¬ HasCountableIWeight X := by
  classical
  rintro ⟨Y, _, f, _, _, hf, hi, -⟩
  obtain ⟨B, hB⟩ : ∃ B : ℕ → Set Y, IsTopologicalBasis (range B) := by
    obtain ⟨B, hB, -, hB'⟩ := exists_countable_basis Y
    have hne : B.Nonempty := by
      obtain ⟨V, hV, -⟩ := hB'.exists_subset_of_mem_open (mem_univ (f (.inl [], true))) isOpen_univ
      exact ⟨V, hV⟩
    obtain ⟨g, rfl⟩ := hB.exists_eq_range hne
    exact ⟨g, hB'⟩
  -- the branch that codes the traces of the basic sets on one sheet
  let t : ℕ × List Bool → Bool := fun a ↦ decide (f (.inl a.2, false) ∈ B a.1)
  let x : Branch := fun n ↦ ((Encodable.decode n : Option (ℕ × List Bool)).map t).getD false
  have hx : ∀ n, sgn x n = true ↔ f (.inl (rst x n), false) ∈ B (Nat.unpair n).1 := fun n ↦ by
    simp [sgn, x, t]
  have hne : f (.inr x, false) ≠ f (.inr x, true) := fun h ↦
    Bool.false_ne_true (congrArg Prod.snd (hi h))
  obtain ⟨U, V, hU, hV, hxU, hxV, hUV⟩ := t2_separation hne
  obtain ⟨_, ⟨k, rfl⟩, hk, hkU⟩ := hB.exists_subset_of_mem_open hxU hU
  have h0 : ∀ᶠ n in atTop, f (near x false n) ∈ B k :=
    ((hf.tendsto _).comp (tendsto_near x false)).eventually_mem
      ((hB.isOpen ⟨k, rfl⟩).mem_nhds hk)
  have h1 : ∀ᶠ n in atTop, f (near x true n) ∈ V :=
    ((hf.tendsto _).comp (tendsto_near x true)).eventually_mem (hV.mem_nhds hxV)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h0.and h1)
  obtain ⟨h2, h3⟩ := hN (Nat.pair k N) (Nat.right_le_pair k N)
  have h4 := hx (Nat.pair k N)
  rw [Nat.unpair_pair] at h4
  cases h5 : sgn x (Nat.pair k N) with
  | false =>
    simp only [near, h5, Bool.xor_false] at h2
    rw [h4.2 h2] at h5
    exact Bool.false_ne_true h5.symm
  | true =>
    simp only [near, h5, Bool.xor_self] at h3
    exact disjoint_left.1 hUV (hkU (h4.1 h5)) h3

/-- Countable i-weight of the orbit space of an action of a compact metrizable group does not
imply countable i-weight of the space. -/
public theorem op2360 : ¬ CompactMetricGroupActionCountableIWeightOrbitSpace := by
  intro h
  exact not_iweight (h C2 X Q act orb inferInstance inferInstance inferInstance inferInstance
    inferInstance isGAction_act isQuotientMap_orb orb_eq_iff iweight_orbit)

end TopologyByExample.OpenProblems.Resolved.TwoSheets
