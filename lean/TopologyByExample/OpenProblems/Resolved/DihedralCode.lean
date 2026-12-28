/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.NumberTheory.Padics.ProperSpace
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# An equivariant code for the maps `x ↦ ±x + k` of the integers

The group `Dih` of the maps `x ↦ ± x + k`, with `k` an integer, acts on the integers and on the
compact ring of `2`-adic integers. On the set `generic` of the `2`-adic integers `m` for which
`2 m` is not an integer the action is free. A recursion of length continuum produces a function
`φ` from the `2`-adic integers to the integers which is equivariant on `generic`, whose fibre over
`0` is dense, and which defeats every permutation `h` of the integers outside `Dih`: there is a set
`D` of integers which converges to a generic point `m`, whose image `h '' D` converges to a point
`e`, and such that `h (φ m) ≠ φ e` if `e` is generic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DihedralSpace

/-! ### The group -/

/-- The infinite dihedral group, as the group of the maps `x ↦ sgn * x + shift`. -/
@[ext] public structure Dih where
  /-- The sign. -/
  sgn : ℤˣ
  /-- The translation part. -/
  shift : ℤ

namespace Dih

public instance : Group Dih where
  mul a b := ⟨a.sgn * b.sgn, a.sgn * b.shift + a.shift⟩
  one := ⟨1, 0⟩
  inv a := ⟨a.sgn⁻¹, -(((a.sgn⁻¹ : ℤˣ) : ℤ) * a.shift)⟩
  mul_assoc a b c := by
    ext
    · exact congrArg Units.val (mul_assoc a.sgn b.sgn c.sgn)
    · change ((a.sgn * b.sgn : ℤˣ) : ℤ) * c.shift + (a.sgn * b.shift + a.shift) =
        a.sgn * (b.sgn * c.shift + b.shift) + a.shift
      push_cast
      ring
  one_mul a := by
    ext
    · exact congrArg Units.val (one_mul a.sgn)
    · change ((1 : ℤˣ) : ℤ) * a.shift + 0 = a.shift
      simp
  mul_one a := by
    ext
    · exact congrArg Units.val (mul_one a.sgn)
    · change (a.sgn : ℤ) * 0 + a.shift = a.shift
      simp
  inv_mul_cancel a := by
    ext
    · exact congrArg Units.val (inv_mul_cancel a.sgn)
    · change ((a.sgn⁻¹ : ℤˣ) : ℤ) * a.shift + -(((a.sgn⁻¹ : ℤˣ) : ℤ) * a.shift) = 0
      ring

public instance (R : Type*) [Ring R] : MulAction Dih R where
  smul a x := ((a.sgn : ℤ) : R) * x + (a.shift : R)
  one_smul x := by
    change (((1 : ℤˣ) : ℤ) : R) * x + ((0 : ℤ) : R) = x
    simp
  mul_smul a b x := by
    change (((a.sgn * b.sgn : ℤˣ) : ℤ) : R) * x + ((a.sgn * b.shift + a.shift : ℤ) : R) =
      ((a.sgn : ℤ) : R) * (((b.sgn : ℤ) : R) * x + (b.shift : R)) + (a.shift : R)
    push_cast
    rw [mul_add, mul_assoc, add_assoc]

public theorem smul_def {R : Type*} [Ring R] (a : Dih) (x : R) :
    a • x = ((a.sgn : ℤ) : R) * x + (a.shift : R) := rfl

public theorem cast_smul {R : Type*} [Ring R] (a : Dih) (n : ℤ) :
    ((a • n : ℤ) : R) = a • (n : R) := by
  simp [smul_def]

public instance : Countable Dih :=
  Function.Injective.countable (f := fun a : Dih ↦ (a.sgn, a.shift)) fun a b h ↦ by
    ext
    · exact congrArg (fun p : ℤˣ × ℤ ↦ (p.1 : ℤ)) h
    · exact congrArg Prod.snd h

end Dih

/-! ### Choices along a well-founded relation -/

/-- A choice made along a well-founded relation. -/
public theorem exists_greedy {A D : Type*} {r : A → A → Prop} (hr : WellFounded r)
    (R : (a : A) → ((b : A) → r b a → D) → D → Prop) (h : ∀ a s, ∃ d, R a s d) :
    ∃ f : A → D, ∀ a, R a (fun b _ ↦ f b) (f a) := by
  choose g hg using h
  refine ⟨hr.fix g, fun a ↦ ?_⟩
  have := hg a (fun b _ ↦ hr.fix g b)
  rwa [← hr.fix_eq g a] at this

/-- An equivariant function on a set with a free action, subject to one constraint for each index:
the constraint for `α` concerns the values at `m α` and `e α`, and the orbit of `m α` is new. -/
public theorem exists_equivariant {G M Z ι : Type*} [Group G] [MulAction G M] [MulAction G Z]
    [LinearOrder ι] [WellFoundedLT ι] [Nonempty Z] {M₀ : Set M}
    (inv : ∀ (g : G), ∀ x ∈ M₀, g • x ∈ M₀) (free : ∀ x ∈ M₀, ∀ g : G, g • x = x → g = 1)
    {m e : ι → M} (new : ∀ α, ∀ β < α, ∀ g : G, m α ≠ g • m β)
    (new' : ∀ α, ∀ β < α, ∀ g : G, m α ≠ g • e β) (Q : ι → Z → Z → Prop)
    (h1 : ∀ α u, ∃ p, Q α p u) (h2 : ∀ α, ∀ g : G, ∃ p, Q α p (g • p)) :
    ∃ φ : M → Z, (∀ x ∈ M₀, ∀ g : G, φ (g • x) = g • φ x) ∧
      ∀ α, Q α (φ (m α)) (φ (e α)) := by
  classical
  let q : M → MulAction.orbitRel.Quotient G M := fun x ↦ Quotient.mk'' x
  have hq : ∀ x y : M, q x = q y ↔ ∃ g : G, g • y = x := fun x y ↦ by
    change (Quotient.mk'' x : MulAction.orbitRel.Quotient G M) = Quotient.mk'' y ↔ _
    rw [Quotient.eq'']
    rfl
  have hout : ∀ x : M, ∃ g : G, g • (q x).out = x := fun x ↦
    (hq _ _).1 (Quotient.out_eq' (q x)).symm
  choose σ hσ using hout
  have inj : ∀ α β, q (m α) = q (m β) → α = β := fun α β h ↦ by
    obtain ⟨g, hg⟩ := (hq _ _).1 h
    rcases lt_trichotomy α β with hlt | heq | hlt
    · exact absurd (by rw [← hg, inv_smul_smul]) (new β α hlt g⁻¹)
    · exact heq
    · exact absurd hg.symm (new α β hlt g)
  let r : MulAction.orbitRel.Quotient G M → MulAction.orbitRel.Quotient G M → Prop :=
    fun o' o ↦ o' ≠ o ∧ ∃ α, q (m α) = o ∧ q (e α) = o'
  have acc : ∀ α, Acc r (q (m α)) := fun α ↦ by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      refine ⟨_, fun o ⟨hne, α', h, h'⟩ ↦ ?_⟩
      obtain rfl := inj _ _ h
      by_cases ho : ∃ β, q (m β) = o
      · obtain ⟨β, rfl⟩ := ho
        rcases lt_trichotomy β α' with hlt | heq | hlt
        · exact ih β hlt
        · exact absurd (congrArg (fun γ ↦ q (m γ)) heq) hne
        · obtain ⟨g, hg⟩ := (hq _ _).1 h'.symm
          exact absurd hg.symm (new' β α' hlt g)
      · exact ⟨_, fun o' ⟨_, β, hβ, _⟩ ↦ absurd ⟨β, hβ⟩ ho⟩
  have wf : WellFounded r := ⟨fun o ↦ by
    by_cases ho : ∃ β, q (m β) = o
    · obtain ⟨β, rfl⟩ := ho
      exact acc β
    · exact ⟨_, fun o' ⟨_, β, hβ, _⟩ ↦ absurd ⟨β, hβ⟩ ho⟩⟩
  obtain ⟨c, hc⟩ := exists_greedy (D := Z) wf
    (fun o s d ↦ ∀ α, ∀ h : q (m α) = o,
      if h' : q (e α) = o then Q α (σ (m α) • d) (σ (e α) • d)
      else Q α (σ (m α) • d) (σ (e α) • s (q (e α)) ⟨h', α, h, rfl⟩)) (fun o s ↦ by
    by_cases ho : ∃ α, q (m α) = o
    · obtain ⟨α, rfl⟩ := ho
      by_cases h' : q (e α) = q (m α)
      · obtain ⟨p, hp⟩ := h2 α (σ (e α) * (σ (m α))⁻¹)
        refine ⟨(σ (m α))⁻¹ • p, fun β hβ ↦ ?_⟩
        obtain rfl := inj _ _ hβ
        rw [dite_eq_left h', smul_inv_smul, ← mul_smul]
        exact hp
      · obtain ⟨p, hp⟩ := h1 α (σ (e α) • s (q (e α)) ⟨h', α, rfl, rfl⟩)
        refine ⟨(σ (m α))⁻¹ • p, fun β hβ ↦ ?_⟩
        obtain rfl := inj _ _ hβ
        rw [dite_eq_right h', smul_inv_smul]
        exact hp
    · exact ⟨Classical.arbitrary Z, fun α h ↦ absurd ⟨α, h⟩ ho⟩)
  refine ⟨fun x ↦ σ x • c (q x), fun x hx g ↦ ?_, fun α ↦ ?_⟩
  · have hqq : q (g • x) = q x := (hq _ _).2 ⟨g, rfl⟩
    have h0 : (q x).out ∈ M₀ := by
      have := inv (σ x)⁻¹ x hx
      rwa [inv_smul_eq_iff.2 (hσ x).symm] at this
    have h3 : (g * σ x)⁻¹ * σ (g • x) = 1 := by
      refine free _ h0 _ ?_
      rw [mul_smul, inv_smul_eq_iff, mul_smul, hσ x]
      conv_lhs => rw [← hqq]
      exact hσ (g • x)
    change σ (g • x) • c (q (g • x)) = g • σ x • c (q x)
    rw [hqq, ← inv_mul_eq_one.1 h3, mul_smul]
  · have := hc (q (m α)) α rfl
    split_ifs at this with h'
    · change Q α (σ (m α) • c (q (m α))) (σ (e α) • c (q (e α)))
      rwa [h']
    · exact this

/-! ### Generic points of the `2`-adic integers -/

/-- The `2`-adic integers `m` for which `2 m` is not an integer. -/
@[expose] public def generic : Set ℤ_[2] := {m | ∀ n : ℤ, 2 * m ≠ n}

public theorem ne_cast {m : ℤ_[2]} (hm : m ∈ generic) (n : ℤ) : m ≠ n := fun h ↦
  hm (2 * n) (by rw [h]; push_cast; rfl)

public theorem smul_mem (g : Dih) (x : ℤ_[2]) (hx : x ∈ generic) : g • x ∈ generic := by
  intro n hn
  refine hx (g.sgn * (n - 2 * g.shift)) ?_
  have h1 : ((g.sgn : ℤ) : ℤ_[2]) * ((g.sgn : ℤ) : ℤ_[2]) = 1 := by
    rw [← Int.cast_mul, Int.units_coe_mul_self, Int.cast_one]
  push_cast
  rw [← hn, Dih.smul_def]
  linear_combination (-(2 * x)) * h1

private theorem free (x : ℤ_[2]) (hx : x ∈ generic) (g : Dih) (h : g • x = x) : g = 1 := by
  rw [Dih.smul_def] at h
  rcases Int.units_eq_one_or g.sgn with h1 | h1
  · rw [h1] at h
    have h2 : ((g.shift : ℤ) : ℤ_[2]) = ((0 : ℤ) : ℤ_[2]) := by
      push_cast at h ⊢
      linear_combination h
    exact Dih.ext (by rw [h1]; rfl) (Int.cast_injective h2)
  · rw [h1] at h
    refine absurd ?_ (hx g.shift)
    push_cast at h
    linear_combination -h

private theorem countable_compl : (genericᶜ : Set ℤ_[2]).Countable := by
  refine ((countable_range fun n : ℤ ↦ (n : ℤ_[2])).preimage
    (f := fun m : ℤ_[2] ↦ 2 * m) (mul_right_injective₀ two_ne_zero)).mono fun m hm ↦ ?_
  simp only [generic, mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hm
  obtain ⟨n, hn⟩ := hm
  exact ⟨n, hn.symm⟩

private theorem continuum_le {V : Set ℤ_[2]} (hV : IsOpen V) (hne : V.Nonempty) : 𝔠 ≤ #V := by
  have h := continuum_le_cardinal_of_isOpen ℚ_[2]
    (PadicInt.isOpenEmbedding_coe.isOpenMap V hV) (hne.image _)
  exact h.trans mk_image_le

/-- Fewer than continuum many points do not exhaust the generic points of a nonempty open set. -/
private theorem exists_generic {V : Set ℤ_[2]} (hV : IsOpen V) (hne : V.Nonempty)
    {E : Set ℤ_[2]} (hE : #E < 𝔠) : ∃ m ∈ V, m ∈ generic ∧ m ∉ E := by
  by_contra! h
  have h1 : V ⊆ genericᶜ ∪ E := fun m hm ↦ by
    by_cases hg : m ∈ generic
    · exact Or.inr (h m hm hg)
    · exact Or.inl hg
  refine (continuum_le hV hne).not_gt (((mk_le_mk_of_subset h1).trans (mk_union_le _ _)).trans_lt
    (add_lt_of_lt aleph0_le_continuum ?_ hE))
  exact (le_aleph0_iff_set_countable.2 countable_compl).trans_lt aleph0_lt_continuum

/-! ### Convergent sets of integers -/

/-- The set `D` of integers is infinite, converges to `m`, and its image under `h` converges to
`e`. -/
@[expose] public def Moves (h : ℤ → ℤ) (m e : ℤ_[2]) : Prop :=
  ∃ D : Set ℤ, D.Infinite ∧ Tendsto (fun n : ℤ ↦ (n : ℤ_[2])) (cofinite ⊓ 𝓟 D) (𝓝 m) ∧
    Tendsto (fun n : ℤ ↦ ((h n : ℤ) : ℤ_[2])) (cofinite ⊓ 𝓟 D) (𝓝 e)

/-- A countably generated filter finer than the cofinite one is coarser than the cofinite filter of
some infinite set. -/
public theorem exists_infinite (H : Filter ℤ) [H.NeBot] [H.IsCountablyGenerated]
    (hcof : H ≤ cofinite) : ∃ D : Set ℤ, D.Infinite ∧ cofinite ⊓ 𝓟 D ≤ H := by
  obtain ⟨d, hd⟩ := H.exists_seq_tendsto
  refine ⟨range d, fun hfin ↦ ?_, fun U hU ↦ ?_⟩
  · have h1 : ∀ᶠ k in atTop, d k ∈ (range d)ᶜ := hd (hcof hfin.compl_mem_cofinite)
    obtain ⟨k, hk⟩ := h1.exists
    exact hk ⟨k, rfl⟩
  · rw [mem_inf_principal, mem_cofinite]
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hd hU)
    refine ((finite_lt_nat N).image d).subset fun n hn ↦ ?_
    simp only [mem_compl_iff, mem_ofPred_eq, Classical.not_imp] at hn
    obtain ⟨⟨k, rfl⟩, hk⟩ := hn
    exact ⟨k, not_le.1 fun h ↦ hk (hN k h), rfl⟩

/-- The integers near a generic point avoid any given finite set. -/
public theorem comap_le_cofinite {m : ℤ_[2]} (hm : m ∈ generic) :
    comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 m) ≤ cofinite := fun s hs ↦ by
  refine ⟨((fun n : ℤ ↦ (n : ℤ_[2])) '' sᶜ)ᶜ,
    ((Finite.image _ hs).isClosed.isOpen_compl).mem_nhds ?_, fun n hn ↦ ?_⟩
  · rintro ⟨n, _, hn⟩
    exact ne_cast hm n hn.symm
  · by_contra hns
    exact hn ⟨n, hns, rfl⟩

private theorem exists_moves (h : ℤ → ℤ) {m : ℤ_[2]} (hm : m ∈ generic) : ∃ e, Moves h m e := by
  let F : Filter ℤ := comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 m)
  have hF : F.NeBot := comap_neBot fun s hs ↦ by
    obtain ⟨_, hx, n, rfl⟩ := mem_closure_iff_nhds.1 (PadicInt.denseRange_intCast m) s hs
    exact ⟨n, hx⟩
  obtain ⟨e, he⟩ := exists_clusterPt_of_compactSpace
    (map (fun n : ℤ ↦ ((h n : ℤ) : ℤ_[2])) F)
  let H : Filter ℤ := F ⊓ comap (fun n : ℤ ↦ ((h n : ℤ) : ℤ_[2])) (𝓝 e)
  have hH : H.NeBot := by
    have h1 : (map (fun n : ℤ ↦ ((h n : ℤ) : ℤ_[2])) F ⊓ 𝓝 e).NeBot := by
      rw [inf_comm]; exact he
    rw [← Filter.push_pull] at h1
    exact h1.of_map
  obtain ⟨D, hD, hle⟩ := exists_infinite H (inf_le_left.trans (comap_le_cofinite hm))
  exact ⟨e, D, hD, tendsto_comap.mono_left (hle.trans inf_le_left),
    tendsto_comap.mono_left (hle.trans inf_le_right)⟩

/-! ### The code -/

/-- The requirements: a permutation of the integers or a member of a countable base. -/
private abbrev Task : Type :=
  Equiv.Perm ℤ ⊕ (TopologicalSpace.countableBasis ℤ_[2])

private theorem mk_task_le : #Task ≤ 𝔠 := by
  have h1 : #(Equiv.Perm ℤ) ≤ 𝔠 := by
    refine (mk_le_of_injective (f := fun h : Equiv.Perm ℤ ↦ (h : ℤ → ℤ))
      DFunLike.coe_injective).trans ?_
    simp
  have h2 : #(TopologicalSpace.countableBasis ℤ_[2]) ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.2 (TopologicalSpace.countable_countableBasis _)).trans
      aleph0_le_continuum
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add h1 h2).trans (continuum_add_self).le

/-- **The code.** A function from the `2`-adic integers to the integers which is equivariant on the
generic points, has a dense fibre over `0`, and defeats every permutation outside `Dih`. -/
public theorem exists_code : ∃ φ : ℤ_[2] → ℤ,
    (∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) ∧
    (∀ V : Set ℤ_[2], IsOpen V → V.Nonempty → ∃ m ∈ V, m ∈ generic ∧ φ m = 0) ∧
    ∀ h : Equiv.Perm ℤ, (∀ g : Dih, ∃ p : ℤ, h p ≠ g • p) →
      ∃ m ∈ generic, ∃ e, Moves h m e ∧ (e ∈ generic → h (φ m) ≠ φ e) := by
  classical
  let ι : Type := (ord 𝔠).ToType
  have hι : #ι = 𝔠 := mk_ord_toType 𝔠
  obtain ⟨t, ht⟩ : ∃ t : ι → Task, Function.Surjective t := by
    have : Nonempty Task := ⟨Sum.inl 1⟩
    obtain ⟨f⟩ : Nonempty (Task ↪ ι) := by
      rw [← Cardinal.le_def, hι]
      exact mk_task_le
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  let P : Task → ℤ_[2] → ℤ_[2] → Prop := fun a m e ↦
    Sum.elim (fun h : Equiv.Perm ℤ ↦ Moves h m e) (fun V ↦ m ∈ V.val ∧ e = m) a
  obtain ⟨f, hf⟩ := exists_greedy (D := ℤ_[2] × ℤ_[2]) (r := ((· < ·) : ι → ι → Prop))
    wellFounded_lt
    (fun α s d ↦ d.1 ∈ generic ∧ P (t α) d.1 d.2 ∧
      ∀ β, ∀ h : β < α, ∀ g : Dih, d.1 ≠ g • (s β h).1 ∧ d.1 ≠ g • (s β h).2) (fun α s ↦ by
    let u : Iio α × Dih × Bool → ℤ_[2] := fun y ↦
      y.2.1 • (if y.2.2 then (s y.1.val y.1.property).1 else (s y.1.val y.1.property).2)
    have hα : #(Iio α) < 𝔠 := by
      have h := mk_Iio_lt α (by rw [hι, Ordinal.type_toType])
      rwa [hι] at h
    have hu : #(range u) < 𝔠 := by
      refine mk_range_le.trans_lt ?_
      rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt aleph0_le_continuum hα
        ((mk_le_aleph0 (α := Dih × Bool)).trans_lt aleph0_lt_continuum)
    obtain ⟨V, hV, hVne, hVP⟩ : ∃ V : Set ℤ_[2], IsOpen V ∧ V.Nonempty ∧
        ∀ m ∈ V, m ∈ generic → ∃ e, P (t α) m e := by
      rcases h : t α with a | V
      · exact ⟨univ, isOpen_univ, univ_nonempty, fun m _ hm ↦ exists_moves a hm⟩
      · exact ⟨V.val, TopologicalSpace.isOpen_of_mem_countableBasis V.property,
          TopologicalSpace.nonempty_of_mem_countableBasis V.property, fun m hm _ ↦ ⟨m, hm, rfl⟩⟩
    obtain ⟨m, hmV, hm, hmu⟩ := exists_generic hV hVne hu
    obtain ⟨e, he⟩ := hVP m hmV hm
    exact ⟨(m, e), hm, he, fun β hβ g ↦
      ⟨fun h ↦ hmu ⟨(⟨β, hβ⟩, g, true), h.symm⟩, fun h ↦ hmu ⟨(⟨β, hβ⟩, g, false), h.symm⟩⟩⟩)
  let Q : ι → ℤ → ℤ → Prop := fun α p u ↦
    Sum.elim (fun h : Equiv.Perm ℤ ↦ (∀ g : Dih, ∃ p : ℤ, h p ≠ g • p) → h p ≠ u)
      (fun _ ↦ p = 0) (t α)
  obtain ⟨φ, hφ, hQ⟩ := exists_equivariant (G := Dih) (Z := ℤ) (M₀ := generic) smul_mem free
    (m := fun α ↦ (f α).1) (e := fun α ↦ (f α).2)
    (fun α β hβ g ↦ ((hf α).2.2 β hβ g).1) (fun α β hβ g ↦ ((hf α).2.2 β hβ g).2) Q
    (fun α u ↦ by
      simp only [Q]
      rcases t α with a | V
      · exact ⟨a.symm (u + 1), fun _ ↦ by simp⟩
      · exact ⟨0, rfl⟩)
    (fun α g ↦ by
      simp only [Q]
      rcases t α with a | V
      · by_cases h : ∀ g : Dih, ∃ p : ℤ, a p ≠ g • p
        · obtain ⟨p, hp⟩ := h g
          exact ⟨p, fun _ ↦ hp⟩
        · exact ⟨0, fun h' ↦ absurd h' h⟩
      · exact ⟨0, rfl⟩)
  refine ⟨φ, hφ, fun V hV hne ↦ ?_, fun h hh ↦ ?_⟩
  · obtain ⟨x, hx⟩ := hne
    obtain ⟨B, hB, -, hBV⟩ :=
      (TopologicalSpace.isBasis_countableBasis ℤ_[2]).exists_subset_of_mem_open hx hV
    obtain ⟨α, hα⟩ := ht (Sum.inr ⟨B, hB⟩)
    have h1 := (hf α).2.1
    have h2 := hQ α
    simp only [P, Q, hα, Sum.elim_inr] at h1 h2
    exact ⟨(f α).1, hBV h1.1, (hf α).1, h2⟩
  · obtain ⟨α, hα⟩ := ht (Sum.inl h)
    have h1 := (hf α).2.1
    have h2 := hQ α
    simp only [P, Q, hα, Sum.elim_inl] at h1 h2
    exact ⟨(f α).1, (hf α).1, (f α).2, h1, fun _ ↦ h2 hh⟩

end TopologyByExample.OpenProblems.Resolved.DihedralSpace
