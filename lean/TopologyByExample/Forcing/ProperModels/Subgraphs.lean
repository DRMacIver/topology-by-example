/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.BigFamilyRows
public import TopologyByExample.Forcing.ProperPreservation.ClosedFamily

/-!
# Regions below functions

Consider sets of pairs `(n, k)` of natural numbers which contain with `(n, k)` all pairs `(n', k')`
with `n ≤ n'` and `k' ≤ k`. If such a set has bounded columns, then it is the region below a
function. A sequence of sets, each containing pairs with arbitrarily large first coordinate, always
has such a region in the same model that meets all its members. Suppose that in an extension of a
model of CH the regions of the ground model still meet all members of such sequences. Then the
functions of the ground model are unbounded, and `𝔟 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel RowHitting FilterMiller ProperPreservation LaverHitting

/-- The row with number `m` consists of the pairs `(n, k)` with `m ≤ n`. -/
noncomputable def columnRows : ZFSet.{u} := graph fun (m : ℕ) (i : ℕ × ℕ) ↦ m ≤ i.1

/-- A pair `(n, k)` is related to the pairs `(n', k')` with `n ≤ n'` and `k' ≤ k`. -/
noncomputable def lowerRight : ZFSet.{u} :=
  graph fun i j : ℕ × ℕ ↦ i.1 ≤ j.1 ∧ j.2 ≤ i.2

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The relation belongs to each model. -/
theorem columnRows_mem : columnRows.{u} ∈ V := graph_mem (by rdef)

/-- The relation belongs to each model. -/
theorem lowerRight_mem : lowerRight.{u} ∈ V := graph_mem (by rdef)

private theorem mem_graph' {α β : Type} [Coded α] [Coded β] {R : α → β → Prop} {x y : ZFSet.{u}}
    (hx : x ∈ ZFSet.omega) (hy : y ∈ ZFSet.omega) :
    ZFSet.pair x y ∈ graph R ↔ R (de α x) (de β y) := by
  rw [← mem_graph.{u} (R := R), en_de hx, en_de hy]

/-- Two members of a row have a common predecessor in the row. -/
theorem directedRows : DirectedRows columnRows.{u} lowerRight := by
  refine ⟨fun i hi j hj k hk h h' ↦ ?_, fun n hn i hi j hj h h' ↦ ?_⟩
  · rw [lowerRight, mem_graph' hi hj] at h
    rw [lowerRight, mem_graph' hj hk] at h'
    rw [lowerRight, mem_graph' hi hk]
    omega
  · rw [columnRows, mem_graph' hn hi] at h
    rw [columnRows, mem_graph' hn hj] at h'
    refine ⟨en (min (de (ℕ × ℕ) i).1 (de (ℕ × ℕ) j).1, max (de (ℕ × ℕ) i).2 (de (ℕ × ℕ) j).2),
      en_mem_omega _, ?_, ?_, ?_⟩
    · rw [columnRows, mem_graph' hn (en_mem_omega _), de_en]
      omega
    · rw [lowerRight, mem_graph' (en_mem_omega _) hi, de_en]
      omega
    · rw [lowerRight, mem_graph' (en_mem_omega _) hj, de_en]
      omega

/-- No row is empty. -/
theorem nonemptyRows_columnRows : NonemptyRows columnRows.{u} := by
  unfold columnRows graph
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ⟨en (de ℕ m, 0), en_mem_omega _, ?_⟩⟩
  · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  · exact (mem_graph' (R := fun (m : ℕ) (i : ℕ × ℕ) ↦ m ≤ i.1) hm (en_mem_omega _)).mpr
      (by rw [de_en])

/-- The regions of `V`, with bounded columns. -/
private noncomputable def regions (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun B ↦ (∀ i j : ℕ × ℕ, i.1 ≤ j.1 → j.2 ≤ i.2 → i ∈ rd (ℕ × ℕ) B → j ∈ rd (ℕ × ℕ) B) ∧
    ∀ n : ℕ, ∃ k : ℕ, (n, k) ∉ rd (ℕ × ℕ) B) (powersetIn V ZFSet.omega)

private theorem regions_mem : regions V ∈ V :=
  sep_mem_of_definable (DefinablePred.of_iff (P := fun ρ ↦
    (∀ i j : ℕ × ℕ, i.1 ≤ j.1 → j.2 ≤ i.2 → i ∈ rd (ℕ × ℕ) (ρ 0) → j ∈ rd (ℕ × ℕ) (ρ 0)) ∧
      ∀ n : ℕ, ∃ k : ℕ, (n, k) ∉ rd (ℕ × ℕ) (ρ 0)) (by rdef) fun _ _ ↦ Iff.rfl)
    (powersetIn_mem omega_mem)

private theorem closed_of_mem {B : ZFSet.{u}} (hB : B ∈ regions V) : ClosedUnder lowerRight B := by
  intro i hi j hj hij hiB
  rw [lowerRight, mem_graph' hi hj] at hij
  have h := (ZFSet.mem_sep.mp hB).2.1 _ _ hij.1 hij.2 (by simpa [rd, en_de hi])
  simpa [rd, en_de hj] using h

/-- The regions of a model meet the members of the sequences in the model. -/
private theorem catches_regions : CatchesRows V ZFSet.omega columnRows (regions V) := by
  intro D hD hs
  let E (n : ℕ) (i : ℕ × ℕ) : Prop := n ≤ i.1 ∧ ZFSet.pair (en.{u} n) (en i) ∈ D
  have hE : DefinablePred V (fun ρ ↦ E (de ℕ (ρ 0)) (de (ℕ × ℕ) (ρ 1))) := by
    have h : DefinablePred V (fun ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
        ∃ y ∈ (ZFSet.omega : ZFSet.{u}), (de ℕ x = de ℕ (ρ 0) ∧ de (ℕ × ℕ) y = de (ℕ × ℕ) (ρ 1) ∧
          de ℕ x ≤ (de (ℕ × ℕ) y).1) ∧ ZFSet.pair x y ∈ D) := by
      have h' : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) = de ℕ (ρ 2) ∧
          de (ℕ × ℕ) (ρ 0) = de (ℕ × ℕ) (ρ 3) ∧ de ℕ (ρ 1) ≤ (de (ℕ × ℕ) (ρ 0)).1) := by rdef
      zfdef [h']
    refine h.of_iff fun ρ _ ↦ ⟨?_, fun ⟨h1, h2⟩ ↦ ⟨_, en_mem_omega _, _, en_mem_omega _,
      ⟨de_en _, de_en _, by simpa⟩, h2⟩⟩
    rintro ⟨x, hx, y, hy, ⟨h1, h2, h3⟩, h⟩
    rw [← en_de (α := ℕ) hx, ← en_de (α := ℕ × ℕ) hy, h1, h2] at h
    exact ⟨h1 ▸ h2 ▸ h3, h⟩
  have hex (n : ℕ) : ∃ a k, E n (a, k) := by
    obtain ⟨i, hi, hie, hin⟩ := hs _ (en_mem_omega n) _ (en_mem_omega n)
    rw [columnRows, mem_graph' (en_mem_omega _) hi, de_en] at hie
    exact ⟨(de (ℕ × ℕ) i).1, (de (ℕ × ℕ) i).2, hie, by rwa [en_de hi]⟩
  let L (n : ℕ) (i : ℕ × ℕ) : Prop :=
    E n i ∧ ∀ j, E n j → i.1 ≤ j.1 ∧ (j.1 = i.1 → i.2 ≤ j.2)
  have hL (n : ℕ) : ∃ i, L n i := by
    classical
    have h := Nat.find_spec (hex n)
    refine ⟨(Nat.find (hex n), Nat.find h), Nat.find_spec h, fun j hj ↦
      ⟨Nat.find_min' (hex n) ⟨j.2, hj⟩, fun he ↦ Nat.find_min' h ?_⟩⟩
    have he : j.1 = Nat.find (hex n) := he
    rw [← he]
    exact hj
  have hLu {n : ℕ} {i j : ℕ × ℕ} (hi : L n i) (hj : L n j) : i = j := by
    have h1 := (hi.2 _ hj.1).1.antisymm (hj.2 _ hi.1).1
    exact Prod.ext h1 (((hi.2 _ hj.1).2 h1.symm).antisymm ((hj.2 _ hi.1).2 h1))
  have hLd : DefinablePred V (fun ρ ↦ L (de ℕ (ρ 0)) (de (ℕ × ℕ) (ρ 1))) := by
    unfold L
    rdef [rel2 hE]
  let T : Set (ℕ × ℕ) := {i | ∃ m, m ≤ i.1 ∧ ∃ c, L m c ∧ i.2 ≤ c.2}
  have hT : st.{u} T ∈ V := STerm.real (by
    unfold T
    rdef [rel2 hLd])
  refine ⟨st T, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hT, st_subset T⟩, ?_, ?_⟩, ?_⟩
  · rw [rd_st]
    rintro i j hij hji ⟨m, hm, c, hc, hic⟩
    exact ⟨m, hm.trans hij, c, hc, hji.trans hic⟩
  · rw [rd_st]
    choose c hc using hL
    refine fun n ↦ ⟨(Finset.range (n + 1)).sup (fun m ↦ (c m).2) + 1, ?_⟩
    rintro ⟨m, hm, i, hi, h⟩
    obtain rfl := hLu hi (hc m)
    have := Finset.le_sup (f := fun m ↦ (c m).2) (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))
    exact absurd (h.trans this) (Nat.not_succ_le_self _)
  · intro n hn
    obtain ⟨c, hc⟩ := hL (de ℕ n)
    refine ⟨en c, en_mem_omega _, ?_, en_mem_st.mpr ⟨_, hc.1.1, c, hc, le_rfl⟩⟩
    have := hc.1.2
    rwa [en_de hn] at this

end Model

/-- If the regions of `V` catch the sequences in `W`, the old functions remain unbounded. -/
private theorem unbounded_of_catches {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) (h : CatchesRows W ZFSet.omega columnRows (regions V)) :
    IsUnboundedIn W (omegaFunsIn V) := by
  have hfun {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn V) := mem_omegaFunsIn.mp hf
  refine ⟨fun f hf ↦
    mem_omegaFunsIn.mpr ⟨hVW (hfun hf).1, (hfun hf).2⟩, fun f hf ↦ ?_⟩
  obtain ⟨hf, hff⟩ := mem_omegaFunsIn.mp hf
  have hfn := isFunction_of_isFunc hff
  obtain ⟨v, hv⟩ : ∃ v : ℕ → ℕ, ∀ {n k : ℕ}, ZFSet.pair (en n) (en k) ∈ f ↔ k = v n := by
    refine ⟨fun n ↦ de ℕ (apply f (en n)), fun {n k} ↦ ?_⟩
    have hm : ZFSet.pair (en n) (apply f (en n)) ∈ f :=
      pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ en_mem_omega n)
    constructor
    · intro h
      beta_reduce
      rw [apply_eq_of_mem hfn h, de_en]
    · rintro rfl
      rwa [en_de (apply_mem_codomain hff (en_mem_omega n))]
  have hvt : Term W (fun ρ ↦ v (de ℕ (ρ 0))) := by
    have h : DefinablePred W (fun ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
        ∃ y ∈ (ZFSet.omega : ZFSet.{u}), (de ℕ x = de ℕ (ρ 1) ∧ de ℕ y = de ℕ (ρ 0)) ∧
          ZFSet.pair x y ∈ f) := by
      have h' : DefinablePred W (fun ρ ↦ de ℕ (ρ 1) = de ℕ (ρ 3) ∧ de ℕ (ρ 0) = de ℕ (ρ 2)) := by
        rdef
      zfdef [h']
    refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, _, en_mem_omega _,
      ⟨de_en _, de_en _⟩, hv.mpr h⟩⟩
    rintro ⟨x, hx, y, hy, ⟨h1, h2⟩, h⟩
    rw [← en_de (α := ℕ) hx, ← en_de (α := ℕ) hy, h1, h2] at h
    exact hv.mp h
  have hvt' {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term W t) : Term W (fun ρ ↦ v (t ρ)) :=
    Term.app1 hvt ht
  obtain ⟨B, hB, hm⟩ := h (graph fun (m : ℕ) (i : ℕ × ℕ) ↦ m ≤ i.1 ∧ v i.1 < i.2)
    (graph_mem (by rdef [hvt'])) fun n hn m hm ↦ by
      refine ⟨en (max (de ℕ n) (de ℕ m), v (max (de ℕ n) (de ℕ m)) + 1), en_mem_omega _, ?_, ?_⟩
      · rw [columnRows, mem_graph' hm (en_mem_omega _), de_en]
        exact le_max_right _ _
      · rw [mem_graph' hn (en_mem_omega _), de_en]
        exact ⟨le_max_left _ _, Nat.lt_succ_self _⟩
  obtain ⟨hBV, hBc, hBb⟩ := ZFSet.mem_sep.mp hB
  have hBV := ((mem_powersetIn omega_mem).mp hBV).1
  have hBr : Real V (rd (ℕ × ℕ) B) := real_rd hBV
  let g := graph.{u} fun n k : ℕ ↦ (n, k) ∉ rd (ℕ × ℕ) B ∧ ∀ j, j < k → (n, j) ∈ rd (ℕ × ℕ) B
  have hg : g ∈ V := graph_mem (by rdef)
  have hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
    · classical
      have hex := hBb (de ℕ n)
      refine ⟨en (Nat.find hex), ?_, fun y hy ↦ ?_⟩
      · refine (mem_graph' hn (en_mem_omega _)).mpr ?_
        rw [de_en]
        exact ⟨Nat.find_spec hex, fun j hj ↦ not_not.mp (Nat.find_min hex hj)⟩
      · obtain ⟨m, hm, i, hi, he, h1, h2⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [← en_de (α := ℕ) hi]
        congr 1
        exact ((Nat.find_eq_iff hex).mpr ⟨h1, fun j hj ↦ not_not.mpr (h2 j hj)⟩).symm
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgf⟩, fun ⟨N, hN, hle⟩ ↦ ?_⟩
  obtain ⟨i, hi, hiD, hiB⟩ := hm N hN
  rw [mem_graph' hN hi] at hiD
  have hlt := hle (en (de (ℕ × ℕ) i).1) (en_mem_omega _) (by
    rw [← en_de (α := ℕ) hN]
    exact zfNat_subset_iff.mpr hiD.1)
  have hgn := pair_apply_mem (isFunction_of_isFunc hgf)
    ((dom_eq_of_isFunc hgf).symm ▸ en_mem_omega (de (ℕ × ℕ) i).1)
  have hgω := apply_mem_codomain hgf (en_mem_omega (de (ℕ × ℕ) i).1)
  rw [mem_graph' (en_mem_omega _) hgω, de_en] at hgn
  rw [← en_de (α := ℕ) hgω, ← en_de (α := ℕ) (apply_mem_codomain hff (en_mem_omega _))] at hlt
  have hlt := zfNat_subset_iff.mp hlt
  have hfv : de ℕ (apply f (en (de (ℕ × ℕ) i).1)) = v (de (ℕ × ℕ) i).1 := hv.mp (by
    rw [en_de (apply_mem_codomain hff (en_mem_omega _))]
    exact pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ en_mem_omega _))
  exact hgn.1 (hBc (de (ℕ × ℕ) i) _ le_rfl (hlt.trans (hfv.trans_le hiD.2.le))
    (by simpa [rd, en_de hi]))

/-- **Ground model functions remain unbounded** in countable support iterations of
proper posets preserving the downward closed regions. -/
theorem csIter_unbounded {M : CTM.{u}} {κ α : ZFSet.{u}} {S : CSIterSpec M κ}
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (Successor.stage S hγ) K),
      RowPreservingOn (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) columnRows
        lowerRight)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G) :
    IsUnboundedIn (M.extend _ hG).carrier (omegaFunsIn M.carrier) :=
  unbounded_of_catches (subset_genericExtension _ hG.one_mem)
    (catchesRows_iterate_on hproper hlim columnRows_mem lowerRight_mem nonemptyRows_columnRows hrow
      hα hG regions_mem (fun _ hB ↦ closed_of_mem hB) catches_regions)

/-- **The bounding number in countable support iterations.** Let every iterand be proper and
preserve the closed sets of pairs. Then `𝔟 = ℵ₁` in the extension of a model of CH. -/
theorem csIter_bounding {M : CTM.{u}} {κ α : ZFSet.{u}} {S : CSIterSpec M κ}
    (hCH : CHIn M.carrier) (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (Successor.stage S hγ) K),
      RowPreservingOn (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) columnRows
        lowerRight)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hVW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hα
    (csIter_shelah_extension S hproper hα)) hG
  obtain ⟨F, hF, hFi⟩ := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem)
    aleph1In_mem (rnd_hasInjectionIn_omegaFunsIn_powerset (M := M.carrier)) hCH
  exact ⟨_, hVW omegaFunsIn_mem, ⟨F, hVW hF, h1 ▸ hFi⟩, csIter_unbounded hproper hlim hrow hα hG⟩

end TopologyByExample.Forcing.ProperIteration
