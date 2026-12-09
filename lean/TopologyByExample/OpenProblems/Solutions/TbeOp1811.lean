/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Resolution of TBE-OP-1811: continuous L-domain function spaces

Formalizes the theorem of Ying-Ming Liu and Ji-Hua Liang, *Solutions to two problems of
J. D. Lawson and M. Mislove*, Topology and its Applications 69 (1996), no. 2, 153–164,
Theorem 1 `(a) => (b)`: if `X` is a core-compact topological space and `P` is a continuous
L-domain equipped with its Scott topology, then the pointwise-ordered space `[X → P]` of
continuous functions is a continuous DCPO.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1811

section WayBelow

variable {P : Type*} [PartialOrder P]

private theorem wayBelow_le {a b : P} (h : WayBelow a b) : a ≤ b := by
  have hdir : DirectedOn (· ≤ ·) ({b} : Set P) := by
    intro x hx y hy
    rw [mem_singleton_iff] at hx hy
    exact ⟨b, rfl, hx.le, hy.le⟩
  obtain ⟨d, hd, had⟩ := h {b} (singleton_nonempty b) hdir b isLUB_singleton le_rfl
  exact hd ▸ had

private theorem wayBelow_of_le_of_wayBelow_of_le {a' a b b' : P}
    (ha : a' ≤ a) (hab : WayBelow a b) (hb : b ≤ b') : WayBelow a' b' := by
  intro D hDne hDdir s hs hbs
  obtain ⟨d, hd, had⟩ := hab D hDne hDdir s hs (hb.trans hbs)
  exact ⟨d, hd, ha.trans had⟩

private theorem wayBelow_interpolation (hC : IsContinuousDCPO P) {a c : P}
    (hac : WayBelow a c) : ∃ b : P, WayBelow a b ∧ WayBelow b c := by
  let I : Set P := {w : P | ∃ b : P, WayBelow w b ∧ WayBelow b c}
  have hIne : I.Nonempty := by
    obtain ⟨b, hbc⟩ := (hC.2 c).1
    obtain ⟨w, hwb⟩ := (hC.2 b).1
    exact ⟨w, b, hwb, hbc⟩
  have hIdir : DirectedOn (· ≤ ·) I := by
    rintro w₁ ⟨b₁, hw₁b₁, hb₁c⟩ w₂ ⟨b₂, hw₂b₂, hb₂c⟩
    obtain ⟨b, hbc, hb₁b, hb₂b⟩ := (hC.2 c).2.1 b₁ hb₁c b₂ hb₂c
    have hw₁b : WayBelow w₁ b := wayBelow_of_le_of_wayBelow_of_le le_rfl hw₁b₁ hb₁b
    have hw₂b : WayBelow w₂ b := wayBelow_of_le_of_wayBelow_of_le le_rfl hw₂b₂ hb₂b
    obtain ⟨w, hwb, hw₁w, hw₂w⟩ := (hC.2 b).2.1 w₁ hw₁b w₂ hw₂b
    exact ⟨w, ⟨b, hwb, hbc⟩, hw₁w, hw₂w⟩
  have hIlub : IsLUB I c := by
    refine ⟨?_, ?_⟩
    · rintro w ⟨b, hwb, hbc⟩
      exact (wayBelow_le hwb).trans (wayBelow_le hbc)
    · intro u hu
      refine (hC.2 c).2.2.2 fun b hbc => ?_
      exact (hC.2 b).2.2.2 fun w hwb => hu ⟨b, hwb, hbc⟩
  obtain ⟨w, ⟨b, hwb, hbc⟩, haw⟩ := hac I hIne hIdir c hIlub le_rfl
  exact ⟨b, wayBelow_of_le_of_wayBelow_of_le haw hwb le_rfl, hbc⟩

private theorem isScottOpen_wayAbove (hC : IsContinuousDCPO P) (z : P) :
    IsScottOpen {p : P | WayBelow z p} := by
  refine ⟨fun x hx y hxy => wayBelow_of_le_of_wayBelow_of_le le_rfl hx hxy, ?_⟩
  intro D hDne hDdir s hs hzs
  obtain ⟨w, hzw, hws⟩ := wayBelow_interpolation hC hzs
  obtain ⟨d, hd, hwd⟩ := hws D hDne hDdir s hs le_rfl
  exact ⟨d, hd, wayBelow_of_le_of_wayBelow_of_le le_rfl hzw hwd⟩

end WayBelow

section LDomain

variable {P : Type*} [PartialOrder P]

/-- Least upper bound of `A` within the principal ideal `↓u`. -/
private noncomputable def localSup (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) : P :=
  (hL.2 u A hA).choose

private theorem localSup_le_bound (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) : localSup hL u A hA ≤ u :=
  (hL.2 u A hA).choose_spec.1

private theorem le_localSup (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) {a : P} (ha : a ∈ A) : a ≤ localSup hL u A hA :=
  (hL.2 u A hA).choose_spec.2.1 a ha

private theorem localSup_le (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) {w : P} (hwu : w ≤ u) (hwA : ∀ a ∈ A, a ≤ w) :
    localSup hL u A hA ≤ w :=
  (hL.2 u A hA).choose_spec.2.2 w hwu hwA

private theorem localSup_eq_of_le (hL : IsContinuousLDomain P) {u v : P} (huv : u ≤ v)
    (A : Set P) (hAu : ∀ a ∈ A, a ≤ u) (hAv : ∀ a ∈ A, a ≤ v) :
    localSup hL u A hAu = localSup hL v A hAv := by
  apply le_antisymm
  · have hsv_le_u : localSup hL v A hAv ≤ u := localSup_le hL v A hAv huv hAu
    exact localSup_le hL u A hAu hsv_le_u (fun a ha => le_localSup hL v A hAv ha)
  · exact localSup_le hL v A hAv ((localSup_le_bound hL u A hAu).trans huv)
      (fun a ha => le_localSup hL u A hAu ha)

/-- Least element `⊥_p` of the principal ideal `↓p`. -/
private noncomputable def localBot (hL : IsContinuousLDomain P) (p : P) : P :=
  localSup hL p ∅ (by simp)

private theorem localBot_le (hL : IsContinuousLDomain P) (p : P) : localBot hL p ≤ p :=
  localSup_le_bound hL p ∅ (by simp)

private theorem localBot_eq_of_le (hL : IsContinuousLDomain P) {p q : P} (hpq : p ≤ q) :
    localBot hL p = localBot hL q :=
  localSup_eq_of_le hL hpq ∅ (by simp) (by simp)

private theorem wayBelow_localBot_self (hL : IsContinuousLDomain P) (p : P) :
    WayBelow (localBot hL p) (localBot hL p) := by
  intro D hDne _ s hs hle
  obtain ⟨d, hd⟩ := hDne
  have h1 : localBot hL p = localBot hL (localBot hL p) :=
    (localBot_eq_of_le hL (localBot_le hL p)).symm
  have h2 : localBot hL (localBot hL p) = localBot hL s := localBot_eq_of_le hL hle
  have h3 : localBot hL d = localBot hL s := localBot_eq_of_le hL (hs.1 hd)
  refine ⟨d, hd, ?_⟩
  rw [h1, h2, ← h3]
  exact localBot_le hL d

private theorem continuous_localBot [tP : TopologicalSpace P] (hL : IsContinuousLDomain P)
    (htP : IsScottTopology tP) : Continuous (localBot hL) := by
  rw [continuous_def]
  intro W _
  have heq : localBot hL ⁻¹' W = ⋃ p ∈ localBot hL ⁻¹' W, {q : P | WayBelow (localBot hL p) q} := by
    ext q
    simp only [mem_preimage, mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hq
      refine ⟨q, hq, ?_⟩
      exact wayBelow_of_le_of_wayBelow_of_le le_rfl (wayBelow_localBot_self hL q) (localBot_le hL q)
    · rintro ⟨p, hp, hwb⟩
      have hle : localBot hL p ≤ q := wayBelow_le hwb
      have hbot : localBot hL p = localBot hL q := by
        calc localBot hL p = localBot hL (localBot hL p) :=
              (localBot_eq_of_le hL (localBot_le hL p)).symm
          _ = localBot hL q := localBot_eq_of_le hL hle
      rwa [← hbot]
  rw [heq]
  exact isOpen_biUnion fun p _ => (htP _).2 (isScottOpen_wayAbove hL.1 (localBot hL p))

/-- Binary join `a ∨_u b` within the principal ideal `↓u`. -/
private noncomputable def localJoin (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : P :=
  localSup hL u {a, b} (fun _ hz => hz.elim (fun h => h ▸ ha) (fun h => h ▸ hb))

private theorem le_localJoin_left (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : a ≤ localJoin hL u a b ha hb :=
  le_localSup hL u {a, b} _ (by simp)

private theorem le_localJoin_right (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : b ≤ localJoin hL u a b ha hb :=
  le_localSup hL u {a, b} _ (by simp)

private theorem localJoin_le_bound (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : localJoin hL u a b ha hb ≤ u :=
  localSup_le_bound hL u {a, b} _

private theorem localJoin_le (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) {w : P} (hwu : w ≤ u) (haw : a ≤ w) (hbw : b ≤ w) :
    localJoin hL u a b ha hb ≤ w :=
  localSup_le hL u {a, b} _ hwu (fun _ hz => hz.elim (fun h => h ▸ haw) (fun h => h ▸ hbw))

private theorem localJoin_mono (hL : IsContinuousLDomain P) (u : P)
    {a₁ a₂ b₁ b₂ : P} (ha₁ : a₁ ≤ u) (hb₁ : b₁ ≤ u) (ha₂ : a₂ ≤ u) (hb₂ : b₂ ≤ u)
    (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) :
    localJoin hL u a₁ b₁ ha₁ hb₁ ≤ localJoin hL u a₂ b₂ ha₂ hb₂ :=
  localJoin_le hL u a₁ b₁ ha₁ hb₁ (localJoin_le_bound hL u a₂ b₂ ha₂ hb₂)
    (ha.trans (le_localJoin_left hL u a₂ b₂ ha₂ hb₂))
    (hb.trans (le_localJoin_right hL u a₂ b₂ ha₂ hb₂))

private theorem localJoin_eq_of_le (hL : IsContinuousLDomain P) {u v : P} (huv : u ≤ v)
    {a b : P} (ha : a ≤ u) (hb : b ≤ u) :
    localJoin hL u a b ha hb = localJoin hL v a b (ha.trans huv) (hb.trans huv) :=
  localSup_eq_of_le hL huv {a, b} _ _

private theorem exists_wayBelow_localJoin_mem (hL : IsContinuousLDomain P)
    {u x₁ x₂ : P} (hx₁ : x₁ ≤ u) (hx₂ : x₂ ≤ u) {U : Set P} (hU : IsScottOpen U)
    (hmem : localJoin hL u x₁ x₂ hx₁ hx₂ ∈ U) :
    ∃ a b : P, ∃ (ha : WayBelow a x₁) (hb : WayBelow b x₂),
      localJoin hL u a b ((wayBelow_le ha).trans hx₁) ((wayBelow_le hb).trans hx₂) ∈ U := by
  let S : Set P := {w : P | ∃ (a b : P) (ha : WayBelow a x₁) (hb : WayBelow b x₂),
    w = localJoin hL u a b ((wayBelow_le ha).trans hx₁) ((wayBelow_le hb).trans hx₂)}
  have hSne : S.Nonempty := by
    obtain ⟨a, ha⟩ := (hL.1.2 x₁).1
    obtain ⟨b, hb⟩ := (hL.1.2 x₂).1
    exact ⟨_, a, b, ha, hb, rfl⟩
  have hSdir : DirectedOn (· ≤ ·) S := by
    rintro w₁ ⟨a₁, b₁, ha₁, hb₁, rfl⟩ w₂ ⟨a₂, b₂, ha₂, hb₂, rfl⟩
    obtain ⟨a, ha, ha₁a, ha₂a⟩ := (hL.1.2 x₁).2.1 a₁ ha₁ a₂ ha₂
    obtain ⟨b, hb, hb₁b, hb₂b⟩ := (hL.1.2 x₂).2.1 b₁ hb₁ b₂ hb₂
    exact ⟨_, ⟨a, b, ha, hb, rfl⟩,
      localJoin_mono hL u _ _ _ _ ha₁a hb₁b,
      localJoin_mono hL u _ _ _ _ ha₂a hb₂b⟩
  obtain ⟨s, hs⟩ := hL.1.1 S hSne hSdir
  have hs_le_join : s ≤ localJoin hL u x₁ x₂ hx₁ hx₂ := by
    refine hs.2 ?_
    rintro w ⟨a, b, ha, hb, rfl⟩
    exact localJoin_mono hL u _ _ hx₁ hx₂ (wayBelow_le ha) (wayBelow_le hb)
  have hs_le_u : s ≤ u := hs_le_join.trans (localJoin_le_bound hL u x₁ x₂ hx₁ hx₂)
  have hx₁_le_s : x₁ ≤ s := by
    refine (hL.1.2 x₁).2.2.2 fun a ha => ?_
    obtain ⟨b₀, hb₀⟩ := (hL.1.2 x₂).1
    exact (le_localJoin_left hL u a b₀ _ _).trans (hs.1 ⟨a, b₀, ha, hb₀, rfl⟩)
  have hx₂_le_s : x₂ ≤ s := by
    refine (hL.1.2 x₂).2.2.2 fun b hb => ?_
    obtain ⟨a₀, ha₀⟩ := (hL.1.2 x₁).1
    exact (le_localJoin_right hL u a₀ b _ _).trans (hs.1 ⟨a₀, b, ha₀, hb, rfl⟩)
  have hjoin_eq_s : localJoin hL u x₁ x₂ hx₁ hx₂ = s :=
    le_antisymm (localJoin_le hL u x₁ x₂ hx₁ hx₂ hs_le_u hx₁_le_s hx₂_le_s) hs_le_join
  obtain ⟨w, ⟨a, b, ha, hb, rfl⟩, hwU⟩ := hU.2 S hSne hSdir s hs (hjoin_eq_s ▸ hmem)
  exact ⟨a, b, ha, hb, hwU⟩

end LDomain

section FunctionSpace

variable {X P : Type*} [TopologicalSpace X] [PartialOrder P] [tP : TopologicalSpace P]

private abbrev FunSpace (X P : Type*) [TopologicalSpace X] [TopologicalSpace P] :=
  {f : X → P // Continuous f}

private theorem directedOn_eval {D : Set (FunSpace X P)} (hDdir : DirectedOn (· ≤ ·) D) (x : X) :
    DirectedOn (· ≤ ·) ((fun f : FunSpace X P => f.val x) '' D) := by
  rintro _ ⟨f₁, hf₁, rfl⟩ _ ⟨f₂, hf₂, rfl⟩
  obtain ⟨f₃, hf₃, h₁, h₂⟩ := hDdir f₁ hf₁ f₂ hf₂
  exact ⟨f₃.val x, ⟨f₃, hf₃, rfl⟩, h₁ x, h₂ x⟩

private theorem exists_lub_funSpace (hC : IsContinuousDCPO P) (htP : IsScottTopology tP)
    {D : Set (FunSpace X P)} (hDne : D.Nonempty) (hDdir : DirectedOn (· ≤ ·) D) :
    ∃ h : FunSpace X P, IsLUB D h ∧
      ∀ x : X, IsLUB ((fun f : FunSpace X P => f.val x) '' D) (h.val x) := by
  have hex : ∀ x : X, ∃ s : P, IsLUB ((fun f : FunSpace X P => f.val x) '' D) s :=
    fun x => hC.1 _ (hDne.image _) (directedOn_eval hDdir x)
  choose hfun hh using hex
  have hcont : Continuous hfun := by
    rw [continuous_def]
    intro W hW
    have hWscott : IsScottOpen W := (htP W).1 hW
    have heq : hfun ⁻¹' W = ⋃ f ∈ D, f.val ⁻¹' W := by
      ext x
      simp only [mem_preimage, mem_iUnion]
      constructor
      · intro hx
        obtain ⟨_, ⟨f, hf, rfl⟩, hfW⟩ :=
          hWscott.2 _ (hDne.image _) (directedOn_eval hDdir x) (hfun x) (hh x) hx
        exact ⟨f, hf, hfW⟩
      · rintro ⟨f, hf, hfx⟩
        exact hWscott.1 _ hfx _ ((hh x).1 ⟨f, hf, rfl⟩)
    rw [heq]
    exact isOpen_biUnion fun f _ => f.property.isOpen_preimage W hW
  refine ⟨⟨hfun, hcont⟩, ⟨?_, ?_⟩, hh⟩
  · intro f hf x
    exact (hh x).1 ⟨f, hf, rfl⟩
  · intro g hg x
    refine (hh x).2 ?_
    rintro _ ⟨f, hf, rfl⟩
    exact hg hf x

private theorem eval_isLUB_of_isLUB (hC : IsContinuousDCPO P) (htP : IsScottTopology tP)
    {D : Set (FunSpace X P)} (hDne : D.Nonempty) (hDdir : DirectedOn (· ≤ ·) D)
    {s : FunSpace X P} (hs : IsLUB D s) (x : X) :
    IsLUB ((fun f : FunSpace X P => f.val x) '' D) (s.val x) := by
  obtain ⟨h, hh, hheval⟩ := exists_lub_funSpace hC htP hDne hDdir
  have hsh : s = h := hs.unique hh
  subst hsh
  exact hheval x

private noncomputable def botFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    (f : FunSpace X P) : FunSpace X P :=
  ⟨fun x => localBot hL (f.val x), (continuous_localBot hL htP).comp f.property⟩

private theorem wayBelow_botFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    (f : FunSpace X P) : WayBelow (botFun hL htP f) f := by
  intro D hDne _ s hs hfs
  obtain ⟨d, hd⟩ := hDne
  refine ⟨d, hd, fun x => ?_⟩
  have h1 : localBot hL (f.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hfs x)
  have h2 : localBot hL (d.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hs.1 hd x)
  change localBot hL (f.val x) ≤ d.val x
  rw [h1, ← h2]
  exact localBot_le hL (d.val x)

private noncomputable def localJoinFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : g₁ ≤ f) (hg₂ : g₂ ≤ f) : FunSpace X P :=
  ⟨fun x => localJoin hL (f.val x) (g₁.val x) (g₂.val x) (hg₁ x) (hg₂ x), by
    rw [continuous_def]
    intro U hU
    have hUscott : IsScottOpen U := (htP U).1 hU
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨a, b, ha, hb, habU⟩ := exists_wayBelow_localJoin_mem hL (hg₁ x) (hg₂ x) hUscott hx
    have haf : WayBelow a (f.val x) := wayBelow_of_le_of_wayBelow_of_le le_rfl ha (hg₁ x)
    have hbf : WayBelow b (f.val x) := wayBelow_of_le_of_wayBelow_of_le le_rfl hb (hg₂ x)
    obtain ⟨c, hcf, hac, hbc⟩ := (hL.1.2 (f.val x)).2.1 a haf b hbf
    have habcU : localJoin hL c a b hac hbc ∈ U := by
      rwa [localJoin_eq_of_le hL (wayBelow_le hcf) hac hbc]
    let N : Set X := g₁.val ⁻¹' {p : P | WayBelow a p} ∩
      g₂.val ⁻¹' {p : P | WayBelow b p} ∩ f.val ⁻¹' {p : P | WayBelow c p}
    refine ⟨N, ?_, ?_, ⟨⟨ha, hb⟩, hcf⟩⟩
    · rintro y ⟨⟨hay, hby⟩, hcy⟩
      have hay' : a ≤ g₁.val y := wayBelow_le hay
      have hby' : b ≤ g₂.val y := wayBelow_le hby
      have hcy' : c ≤ f.val y := wayBelow_le hcy
      have hle : localJoin hL c a b hac hbc ≤
          localJoin hL (f.val y) (g₁.val y) (g₂.val y) (hg₁ y) (hg₂ y) := by
        rw [localJoin_eq_of_le hL hcy' hac hbc]
        exact localJoin_mono hL (f.val y) _ _ (hg₁ y) (hg₂ y) hay' hby'
      exact hUscott.1 _ habcU _ hle
    · refine ((g₁.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 a))).inter
        (g₂.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 b)))).inter
        (f.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 c)))⟩

private theorem le_localJoinFun_left (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : g₁ ≤ f) (hg₂ : g₂ ≤ f) :
    g₁ ≤ localJoinFun hL htP hg₁ hg₂ :=
  fun x => le_localJoin_left hL (f.val x) (g₁.val x) (g₂.val x) (hg₁ x) (hg₂ x)

private theorem le_localJoinFun_right (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : g₁ ≤ f) (hg₂ : g₂ ≤ f) :
    g₂ ≤ localJoinFun hL htP hg₁ hg₂ :=
  fun x => le_localJoin_right hL (f.val x) (g₁.val x) (g₂.val x) (hg₁ x) (hg₂ x)

private theorem wayBelow_localJoinFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : WayBelow g₁ f) (hg₂ : WayBelow g₂ f) :
    WayBelow (localJoinFun hL htP (wayBelow_le hg₁) (wayBelow_le hg₂)) f := by
  intro D hDne hDdir s hs hfs
  obtain ⟨d₁, hd₁, hgd₁⟩ := hg₁ D hDne hDdir s hs hfs
  obtain ⟨d₂, hd₂, hgd₂⟩ := hg₂ D hDne hDdir s hs hfs
  obtain ⟨d, hd, hd₁d, hd₂d⟩ := hDdir d₁ hd₁ d₂ hd₂
  have h1 : g₁ ≤ d := hgd₁.trans hd₁d
  have h2 : g₂ ≤ d := hgd₂.trans hd₂d
  refine ⟨d, hd, fun x => ?_⟩
  change localJoin hL (f.val x) (g₁.val x) (g₂.val x)
      (wayBelow_le hg₁ x) (wayBelow_le hg₂ x) ≤ d.val x
  have hfx : f.val x ≤ s.val x := hfs x
  have hdx : d.val x ≤ s.val x := hs.1 hd x
  have heq : localJoin hL (f.val x) (g₁.val x) (g₂.val x)
        (wayBelow_le hg₁ x) (wayBelow_le hg₂ x) =
      localJoin hL (d.val x) (g₁.val x) (g₂.val x) (h1 x) (h2 x) := by
    calc localJoin hL (f.val x) (g₁.val x) (g₂.val x) _ _
        = localJoin hL (s.val x) (g₁.val x) (g₂.val x) _ _ :=
          localJoin_eq_of_le hL hfx _ _
      _ = localJoin hL (d.val x) (g₁.val x) (g₂.val x) (h1 x) (h2 x) :=
          (localJoin_eq_of_le hL hdx (h1 x) (h2 x)).symm
  rw [heq]
  exact localJoin_le_bound hL (d.val x) (g₁.val x) (g₂.val x) (h1 x) (h2 x)

private theorem exists_stepFun_wayBelow (hX : IsCoreCompactSpace X)
    (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    (f : FunSpace X P) (x₀ : X) (z : P) (hz : WayBelow z (f.val x₀)) :
    ∃ g : FunSpace X P, WayBelow g f ∧ g.val x₀ = z := by
  classical
  let U : Set X := f.val ⁻¹' {p : P | WayBelow z p}
  have hUopen : IsOpen U :=
    f.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 z))
  obtain ⟨V, hVopen, hx₀V, hVU, hVwb⟩ := hX x₀ U hUopen hz
  let stepFun : X → P := fun x => if x ∈ V then z else localBot hL (f.val x)
  have hbotCont : Continuous (fun x => localBot hL (f.val x)) :=
    (continuous_localBot hL htP).comp f.property
  have hstepCont : Continuous stepFun := by
    rw [continuous_def]
    intro W hW
    have hWscott : IsScottOpen W := (htP W).1 hW
    by_cases hzW : z ∈ W
    · have heq : stepFun ⁻¹' W = V ∪ (fun x => localBot hL (f.val x)) ⁻¹' W := by
        ext x
        simp only [mem_preimage, mem_union, stepFun]
        by_cases hxV : x ∈ V
        · simp [hxV, hzW]
        · simp [hxV]
      rw [heq]
      exact hVopen.union (hbotCont.isOpen_preimage W hW)
    · have heq : stepFun ⁻¹' W = (fun x => localBot hL (f.val x)) ⁻¹' W := by
        ext x
        simp only [mem_preimage, stepFun]
        by_cases hxV : x ∈ V
        · simp only [hxV, ↓reduceIte, hzW, false_iff]
          intro hbotW
          have hzf : z ≤ f.val x := wayBelow_le (hVU hxV)
          have hbot_le_z : localBot hL (f.val x) ≤ z := by
            rw [← localBot_eq_of_le hL hzf]
            exact localBot_le hL z
          exact hzW (hWscott.1 _ hbotW _ hbot_le_z)
        · simp [hxV]
      rw [heq]
      exact hbotCont.isOpen_preimage W hW
  let g : FunSpace X P := ⟨stepFun, hstepCont⟩
  refine ⟨g, ?_, by simp [g, stepFun, hx₀V]⟩
  intro D hDne hDdir s hs hfs
  let 𝒰 : Set (Set X) := {W : Set X | ∃ d ∈ D, W = d.val ⁻¹' {p : P | WayBelow z p}}
  have h𝒰open : ∀ W ∈ 𝒰, IsOpen W := by
    rintro W ⟨d, _, rfl⟩
    exact d.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 z))
  have hUcov : U ⊆ ⋃₀ 𝒰 := by
    intro x hxU
    have hzs : WayBelow z (s.val x) := wayBelow_of_le_of_wayBelow_of_le le_rfl hxU (hfs x)
    have hsx : IsLUB ((fun d : FunSpace X P => d.val x) '' D) (s.val x) :=
      eval_isLUB_of_isLUB hL.1 htP hDne hDdir hs x
    obtain ⟨_, ⟨d, hd, rfl⟩, hzd⟩ :=
      (isScottOpen_wayAbove hL.1 z).2 _ (hDne.image _) (directedOn_eval hDdir x) (s.val x) hsx hzs
    exact ⟨d.val ⁻¹' {p : P | WayBelow z p}, ⟨d, hd, rfl⟩, hzd⟩
  obtain ⟨E, hE𝒰, hVE⟩ := hVwb 𝒰 h𝒰open hUcov
  have hdirE : ∀ (E' : Finset (Set X)), (∀ W ∈ E', W ∈ 𝒰) →
      ∃ d ∈ D, ∀ W ∈ E', W ⊆ d.val ⁻¹' {p : P | WayBelow z p} := by
    intro E'
    induction E' using Finset.induction with
    | empty =>
      intro _
      obtain ⟨d, hd⟩ := hDne
      exact ⟨d, hd, by simp⟩
    | @insert W E' _ ih =>
      intro hW'
      obtain ⟨d₁, hd₁, hsub₁⟩ := ih fun W₀ hW₀ => hW' W₀ (Finset.mem_insert_of_mem hW₀)
      obtain ⟨d₂, hd₂, hWeq⟩ := hW' W (Finset.mem_insert_self W E')
      obtain ⟨d, hd, hd₁d, hd₂d⟩ := hDdir d₁ hd₁ d₂ hd₂
      refine ⟨d, hd, fun W₀ hW₀ => ?_⟩
      rcases Finset.mem_insert.1 hW₀ with rfl | hW₀E'
      · intro x hx
        rw [hWeq] at hx
        exact wayBelow_of_le_of_wayBelow_of_le le_rfl hx (hd₂d x)
      · intro x hx
        exact wayBelow_of_le_of_wayBelow_of_le le_rfl (hsub₁ W₀ hW₀E' hx) (hd₁d x)
  obtain ⟨d, hd, hdE⟩ := hdirE E hE𝒰
  refine ⟨d, hd, fun x => ?_⟩
  change stepFun x ≤ d.val x
  by_cases hxV : x ∈ V
  · simp only [stepFun, hxV, ↓reduceIte]
    have hxE := hVE hxV
    simp only [mem_iUnion] at hxE
    obtain ⟨W, hWE, hxW⟩ := hxE
    exact wayBelow_le (hdE W hWE hxW)
  · simp only [stepFun, hxV, ↓reduceIte]
    have h1 : localBot hL (f.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hfs x)
    have h2 : localBot hL (d.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hs.1 hd x)
    rw [h1, ← h2]
    exact localBot_le hL (d.val x)

private theorem isContinuousDCPO_funSpace (hX : IsCoreCompactSpace X)
    (hL : IsContinuousLDomain P) (htP : IsScottTopology tP) :
    IsContinuousDCPO (FunSpace X P) := by
  refine ⟨fun D hDne hDdir => ?_, fun f => ⟨?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨h, hh, _⟩ := exists_lub_funSpace hL.1 htP hDne hDdir
    exact ⟨h, hh⟩
  · exact ⟨botFun hL htP f, wayBelow_botFun hL htP f⟩
  · intro g₁ hg₁ g₂ hg₂
    exact ⟨localJoinFun hL htP (wayBelow_le hg₁) (wayBelow_le hg₂),
      wayBelow_localJoinFun hL htP hg₁ hg₂,
      le_localJoinFun_left hL htP (wayBelow_le hg₁) (wayBelow_le hg₂),
      le_localJoinFun_right hL htP (wayBelow_le hg₁) (wayBelow_le hg₂)⟩
  · intro g hg
    exact wayBelow_le hg
  · intro k hk x₀
    refine (hL.1.2 (f.val x₀)).2.2.2 fun z hz => ?_
    obtain ⟨g, hgf, hgx₀⟩ := exists_stepFun_wayBelow hX hL htP f x₀ z hz
    rw [← hgx₀]
    exact hk hgf x₀

end FunctionSpace

/-- Verified resolution of TBE-OP-1811: if `X` is core-compact and `P` is a continuous L-domain
equipped with its Scott topology, then the pointwise-ordered function space `[X → P]` is a
continuous DCPO (Liu–Liang, 1996, Theorem 1). -/
public theorem proved : LawsonMisloveFunctionSpaceCoreCompactIntoLDomain := by
  intro X P _ _ tP hX hL htP
  let _ : TopologicalSpace P := tP
  exact isContinuousDCPO_funSpace hX hL htP

end TopologyByExample.OpenProblems.Solutions.TbeOp1811
