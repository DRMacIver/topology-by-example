/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Presentation
public import TopologyByExample.Forcing.FreeHechler.Bridge
import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Matching two presentations

An elementary bridge fixes all the data in a countable condition in its source.
The two dense-set arguments can therefore be used with arbitrary presentations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel TreePoset Elementary

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ K A P e S z p R R' : ZFSet.{u}}

/-- The condition numbered `i` has stem `s` in presentation `z`. -/
@[expose] def HasStem (V : Set ZFSet.{u}) (z i s : ZFSet.{u}) : Prop :=
  ∃ S ∈ V, ∃ e ∈ V, ∃ A ∈ V, ∃ P ∈ V, z = ZFSet.pair (ZFSet.pair S e) (ZFSet.pair A P) ∧
    s ∈ A ∧ ∃ F ∈ P, ZFSet.pair i (ZFSet.pair s F) ∈ e

/-- Having a particular stem is uniformly first-order definable. -/
theorem uniform_hasStem : Uniform.{u} fun V _ ρ ↦ HasStem V (ρ 0) (ρ 1) (ρ 2) := by
  unfold HasStem
  uform_auto

omit [TransitiveModel V] in
/-- Unpack the promise paired with a stem in a presentation. -/
theorem read_stem {s : ZFSet.{u}}
    (h : HasStem V (ZFSet.pair (ZFSet.pair S e) (ZFSet.pair A P)) p s) :
    ∃ F ∈ P, s ∈ A ∧ ZFSet.pair p (ZFSet.pair s F) ∈ e := by
  obtain ⟨_, -, _, -, _, -, _, -, h, hs, F, hf, hc⟩ := h
  obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := (by simpa only [ZFSet.pair_inj] using h :
    (_ = _ ∧ _ = _) ∧ _ = _ ∧ _ = _)
  exact ⟨F, hf, hs, hc⟩

/-- Every stem belongs to any transitive model with the same first uncountable ordinal. -/
theorem Presentation.exists_stem {U : Set ZFSet.{u}} [TransitiveModel U]
    (h : Presentation V R z) (ho : aleph1In V = aleph1In U) (hp : p ∈ aleph1In V) :
    ∃ s ∈ U, HasStem V z p s := by
  obtain ⟨S, hS, e, he, A, hA, P, hP, rfl, h⟩ := h
  rcases h with ⟨-, rfl, rfl, h⟩ | ⟨-, -, rfl, rfl, h⟩
  · obtain ⟨s, hs, hc⟩ := h.total _ hp
    exact ⟨s, trans natSeqs_mem hs, S, hS, e, he, _, hA, _, hP, rfl, hs, hc⟩
  · obtain ⟨s, hs, hc⟩ := h.total _ hp
    obtain ⟨-, hs', hf, -⟩ := FreePoset.mem_freeParts.mp hs
    rw [ho] at hs'
    exact ⟨s, mem_of_mem_finSubsetsIn aleph1In_mem
      (mem_finSubsetsIn_of_finite aleph1In_mem hf hs'), S, hS, e, he, _, hA, _, hP, rfl, hs, hc⟩

/-- Read a condition in the common countable part through an elementary bridge. -/
theorem read_code (b : ElemBridge V W θ K) (ha : A ∈ K) (hf : P ∈ K)
    (he : e ∈ K) (hp : p ∈ K) (hfix : b.map p = p)
    (h : ∃ s ∈ A, ∃ F ∈ P, ZFSet.pair p (ZFSet.pair s F) ∈ e) :
    ∃ s ∈ K, ∃ F ∈ K, (s ∈ A ∧ F ∈ P ∧ ZFSet.pair p (ZFSet.pair s F) ∈ e) ∧
      b.map s ∈ b.map A ∧ b.map F ∈ b.map P ∧
        ZFSet.pair p (ZFSet.pair (b.map s) (b.map F)) ∈ b.map e := by
  obtain ⟨s, hs, F, hF, hc⟩ := h
  have k := b.source
  obtain ⟨x, hx, ht, a, h1, f, h2, h3⟩ := k.find ((PureDelta0.pair_mem 3 0 4).and
    (PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))))
    [A, P, p, e] (by simp [ha, hf, hp, he])
    (P := fun x ↦ ZFSet.pair p x ∈ e ∧ ∃ a ∈ A, ∃ f ∈ P, x = ZFSet.pair a f)
    (fun _ _ ↦ Iff.rfl) ⟨_, k.down (k.prod (k.member ha) (k.member hf))
      (ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩), hc, s, hs, F, hF, rfl⟩
  subst x
  obtain ⟨ha', hf'⟩ := k.unpair hx
  refine ⟨a, ha', f, hf', ⟨h1, h2, ht⟩, (b.mem ha' ha).mp h1, (b.mem hf' hf).mp h2, ?_⟩
  rwa [b.mem (k.pair hp hx) he, b.pair hp hx, hfix, b.pair ha' hf'] at ht

/-- The free relations agree below the height of the source model. -/
theorem agree (b : ElemBridge V W θ K) (hk : CountableElemModel V θ K)
    (ho : aleph1In V = aleph1In W) (hb : b.map (aleph1In V) = aleph1In W)
    (hfix : ∀ x ∈ K ∩ aleph1In V, b.map x = x) (hS : S ∈ K) :
    FreePoset.Agree V W S (b.map S) (K ∩ aleph1In V) := by
  have hd := hk.inter_aleph1_isOrdinal.2
  refine ⟨hd, by rwa [← ho], fun h ↦ ?_, fun x hx y hy ↦ ?_, fun c hc ↦ ?_⟩
  · have h0 : (∅ : ZFSet.{u}) ∈ K ∩ aleph1In V :=
      ZFSet.mem_inter.mpr ⟨hk.empty, omega_subset_aleph1In (zfNat_mem_omega 0)⟩
    rw [h] at h0
    exact ZFSet.notMem_empty _ h0
  · have hx' := (ZFSet.mem_inter.mp hx).1
    have hy' := (ZFSet.mem_inter.mp hy).1
    rw [b.mem (hk.pair hx' hy') hS, b.pair hx' hy', hfix _ hx, hfix _ hy]
  · obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (trans aleph1In_mem hd)).mp hc
    have hm : PPointLimit.Model V θ K :=
      ⟨hk.mem, hk.regular, hk.large, hk.toIsCountableElemSubmodel⟩
    have hck := hm.finite_mem hk.empty hf fun _ hx ↦ (ZFSet.mem_inter.mp (hs hx)).1
    have hbc := b.fixed_countable hck (isCountableIn_of_finite (hk.inside hck) hf)
      fun _ hx ↦ hfix _ (hs hx)
    conv_rhs => rw [← hb, ← hbc]
    have he := b.test (PureDelta0.bex 0 (PureDelta0.ball 2 (PureDelta0.pair_mem 0 1 4)))
      [aleph1In V, c, S] (by simp [hk.first, hck, hS])
    exact he

open Hechler FreePoset

/-- The bridge fixes a Hechler bound since it fixes each finite stem. -/
theorem fixed_bound (b : ElemBridge V W θ K)
    (hfs : ∀ x ∈ natSeqs, b.map x = x) {φ : ZFSet.{u}} (hφ : φ ∈ K)
    (h : φ ∈ funsIn V natSeqs ZFSet.omega) : b.map φ = φ := by
  obtain ⟨hv, hf⟩ := (mem_funsIn natSeqs_mem omega_mem).mp h
  have hc := isCountableIn_of_subset hv (prod_mem natSeqs_mem omega_mem) hf.1
    (isCountableIn_prod natSeqs_mem omega_mem isCountableIn_finSeqs_omega isCountableIn_omega)
  refine b.fixed_countable hφ hc fun x hx ↦ ?_
  obtain ⟨s, hs, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
  obtain ⟨hk, hk'⟩ := b.source.unpair (b.source.countable_sub hφ hc hx)
  rw [b.pair hk hk', hfs _ hs, b.fixed_omega hn]

/-- Each promise is fixed and is a subset of the common height. -/
theorem fixed_promise (b : ElemBridge V W θ K)
    (hfix : ∀ x ∈ K ∩ aleph1In V, b.map x = x) (hS : Thin V S)
    {F : ZFSet.{u}} (hk : F ∈ K) (h : F ∈ promises V S) :
    b.map F = F ∧ ∀ z ∈ F, z ⊆ K ∩ aleph1In V := by
  obtain ⟨hv, hs, hf⟩ := (mem_promises (boundedSets_mem hS.mem)).mp h
  have hc := isCountableIn_of_finite hv hf
  have hsmall (z) (hz : z ∈ F) : b.map z = z ∧ z ⊆ K ∩ aleph1In V := by
    have hzk := b.source.countable_sub hk hc hz
    obtain ⟨hzv, hso, -⟩ := mem_boundedSets.mp (hs hz)
    have hzc := hS.bounded _ hzv hso (ZFSet.mem_sep.mp (hs hz)).2
    have hsub : z ⊆ K ∩ aleph1In V := fun _ hx ↦
      ZFSet.mem_inter.mpr ⟨b.source.countable_sub hzk hzc hx, hso hx⟩
    exact ⟨b.fixed_countable hzk hzc (fun _ hx ↦ hfix _ (hsub hx)), hsub⟩
  exact ⟨b.fixed_countable hk hc (fun _ hz ↦ (hsmall _ hz).1), fun _ hz ↦ (hsmall _ hz).2⟩

/-- An elementary comparison of presentations gives compatible projections on the
countable part. Any left condition can be used. If the two copies read the same stem
for a code, both sides may be required to contain that code. -/
theorem Presentation.exists_projects (b : ElemBridge V W θ K)
    (hk : CountableElemModel V θ K) (ho : aleph1In V = aleph1In W)
    (hb : b.map (aleph1In V) = aleph1In W)
    (hfix : ∀ x ∈ K ∩ aleph1In V, b.map x = x) (hfs : ∀ x ∈ natSeqs, b.map x = x)
    (hr : R ∈ V) (hr' : R' ∈ W) (hpre : IsPre (aleph1In V) R)
    (hpre' : IsPre (aleph1In V) R') (hz : z ∈ K)
    (h : Presentation V R z) (h' : Presentation W R' (b.map z)) :
    ∃ C, Pairing.Projects V (aleph1In V) R R' (K ∩ aleph1In V) C ∧
      Pairing.Projects W (aleph1In V) R' R (K ∩ aleph1In V) (flip C) ∧
      (∀ i ∈ aleph1In V, ∃ j ∈ aleph1In V, C i j) ∧
      ∀ i s, HasStem V z i s → HasStem W (b.map z) i s → C i i := by
  obtain ⟨S, -, e, he, A, -, P, -, rfl, h⟩ := h
  obtain ⟨hk₁, hk₂⟩ := hk.unpair hz
  obtain ⟨hS, hek⟩ := hk.unpair hk₁
  obtain ⟨ha, hf⟩ := hk.unpair hk₂
  rw [b.pair hk₁ hk₂, b.pair hS hek, b.pair ha hf] at h' ⊢
  obtain ⟨T, -, e', he', A', -, P', -, heq, h'⟩ := h'
  simp only [ZFSet.pair_inj] at heq
  obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := heq
  have h0 := b.eq hS hk.empty
  rw [b.empty] at h0
  have hsub : K ∩ aleph1In V ⊆ aleph1In V := fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  have how : aleph1In V ∈ W := by rw [ho]; exact aleph1In_mem
  have read (i) (hi : i ∈ K ∩ aleph1In V) :=
    read_code b ha hf hek (ZFSet.mem_inter.mp hi).1 (hfix _ hi)
  rcases h with ⟨h0', rfl, rfl, h⟩ | ⟨h0', hs, rfl, rfl, h⟩
  · obtain ⟨-, ha', hf', h'⟩ := h'.resolve_right (fun H ↦ H.1 (h0.mp h0'))
    rw [← ho] at h'
    have codes (i) (hi : i ∈ K ∩ aleph1In V) :
        ∃ t φ, Hechler.Code V e i t φ ∧ Hechler.Code W (b.map e) i t φ := by
      obtain ⟨t, -, φ, hkφ, hc, hc'⟩ := read i hi (h.total _ (hsub hi))
      rw [ha', hf', hfs _ hc.1, fixed_bound b hfs hkφ hc.2.1] at hc'
      exact ⟨_, _, hc, hc'⟩
    refine ⟨Hechler.Match V W e (b.map e),
      Hechler.projects h h' he hr aleph1In_mem hpre hsub codes, ?_, ?_, ?_⟩
    · have symm : flip (Hechler.Match V W e (b.map e)) = Hechler.Match W V (b.map e) e :=
        funext fun _ ↦ funext fun _ ↦ propext
          ⟨fun ⟨s, f, g, l, r⟩ ↦ ⟨s, g, f, r, l⟩, fun ⟨s, g, f, l, r⟩ ↦ ⟨s, f, g, r, l⟩⟩
      rw [symm]
      refine Hechler.projects h' h he' hr' how hpre' hsub fun i hi ↦ ?_
      obtain ⟨s, φ, l, r⟩ := codes i hi
      exact ⟨s, φ, r, l⟩
    · intro i hi
      obtain ⟨s, ht, φ, hφ, hc⟩ := h.total i hi
      obtain ⟨ψ, hψ, -⟩ := h'.zero
      obtain ⟨j, hj, hc'⟩ := h'.surj _ ht _ hψ
      exact ⟨j, hj, s, φ, ψ, ⟨ht, hφ, hc⟩, ht, hψ, hc'⟩
    · intro i s hi hi'
      rw [ha', hf'] at hi'
      obtain ⟨φ, hφ, ht, hc⟩ := read_stem hi
      obtain ⟨ψ, hψ, _, hc'⟩ := read_stem hi'
      exact ⟨s, φ, ψ, ⟨ht, hφ, hc⟩, ht, hψ, hc'⟩
  · obtain ⟨-, ht, ha', hf', h'⟩ := h'.resolve_left (fun H ↦ h0' (h0.mpr H.1))
    rw [ha', hf', ← ho] at h'
    have hst := agree b hk ho hb hfix hS
    let δ := K ∩ aleph1In V
    have codes (i) (hi : i ∈ δ) : ∃ t F,
        FreePoset.Code V S e i t F ∧ FreePoset.Code W (b.map S) (b.map e) i t F ∧
          t ⊆ δ ∧ ∀ z ∈ F, z ⊆ δ := by
      obtain ⟨t, hkt, F, hkF, hc, hc'⟩ := read i hi (h.total _ (hsub hi))
      obtain ⟨hvt, hso, htf, -⟩ := mem_freeParts.mp hc.1
      have htc := isCountableIn_of_finite hvt htf
      have htδ : t ⊆ δ := fun _ hx ↦ ZFSet.mem_inter.mpr ⟨hk.countable_sub hkt htc hx, hso hx⟩
      obtain ⟨heq, hFδ⟩ := fixed_promise b hfix hs hkF hc.2.1
      rw [ha', hf', heq, b.fixed_countable hkt htc (fun _ hx ↦ hfix _ (htδ hx))] at hc'
      exact ⟨_, _, hc, hc', htδ, hFδ⟩
    refine ⟨FreePoset.Match V W S (b.map S) e (b.map e) δ,
      FreePoset.projects h h' he hr aleph1In_mem hpre hst hs ht hsub codes, ?_, ?_, ?_⟩
    · have symm : flip (FreePoset.Match V W S (b.map S) e (b.map e) δ) =
          FreePoset.Match W V (b.map S) S (b.map e) e δ :=
        funext fun _ ↦ funext fun _ ↦ propext
          ⟨fun ⟨s, F, t, H, l, r, eq⟩ ↦ ⟨t, H, s, F, r, l, eq.symm⟩,
            fun ⟨s, F, t, H, l, r, eq⟩ ↦ ⟨t, H, s, F, r, l, eq.symm⟩⟩
      rw [symm]
      refine FreePoset.projects h' h he' hr' how hpre' hst.symm ht hs hsub fun i hi ↦ ?_
      obtain ⟨s, F, l, r, H⟩ := codes i hi
      exact ⟨s, F, r, l, H⟩
    · intro i hi
      obtain ⟨s, h1, F, h2, hc⟩ := h.total i hi
      have h1' := hst.restrict h1
      have h2' := empty_mem_promises ht.mem
      obtain ⟨j, hj, hc'⟩ := h'.surj _ h1' _ h2'
      refine ⟨j, hj, s, F, _, _, ⟨h1, h2, hc⟩, ⟨h1', h2', hc'⟩, ?_⟩
      exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ ZFSet.mem_inter.mpr ⟨hx, (ZFSet.mem_inter.mp hx).2⟩,
        fun hx ↦ (ZFSet.mem_inter.mp hx).1⟩
    · intro i s hi hi'
      rw [ha', hf'] at hi'
      obtain ⟨φ, hφ, h1, hc⟩ := read_stem hi
      obtain ⟨ψ, hψ, h2, hc'⟩ := read_stem hi'
      exact ⟨s, φ, s, ψ, ⟨h1, hφ, hc⟩, ⟨h2, hψ, hc'⟩, rfl⟩

end TopologyByExample.Forcing.Book
