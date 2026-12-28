/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.NoNewReals.Agree
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# A lower bound for a sequence of names

Let `K ∈ N` be countable elementary submodels, and let `g` be a filter on `K` which meets all
dense sets in `K`. We find a countable set of names in `K` for conditions of the tree poset, which
in one generic extension form a descending sequence meeting all dense sets with names in `K`, and
which have a common lower bound in every extension by a generic filter which contains `g` and
conditions which are generic for `K` and `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
variable {θ θ' B C K N Z a c d e g s t x y α δ ζ τ σ 𝒴 : ZFSet.{u}}

/-- The generic filter contains `g`, and conditions which are generic for `K` and `N`. -/
structure Suits (P : ForcingPoset M.carrier) (K N g : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop where
  generic : IsGeneric P G
  sub : ∀ u ∈ g, u ∈ G
  first : GenFor P K G
  second : GenFor P N G

/-- The set `g` meets all dense sets in `K`. -/
@[expose] def MeetsDense (P : ForcingPoset M.carrier) (K g : ZFSet.{u}) : Prop :=
  ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ g

/-- Suitable filters agree on `K`. -/
theorem Suits.agree (h : Suits P K N g G) (h' : Suits P K N g G') (hg : MeetsDense P K g) :
    Agree P K G G' := fun D hD hs hd ↦ by
  obtain ⟨u, hu, hug⟩ := hg D hD hs hd
  exact ⟨u, hu, h.sub u hug, h'.sub u hug⟩

section Common

variable (hS : Setting P C) (hK : Base P C θ K) (hN : Base P C θ' N) (hKN : K ∈ N)
  (hU : powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
    (binPairs M.carrier)))) ∈ N) (hg : MeetsDense P K g) (hG' : Suits P K N g G')

/-- The sets of branches described by codes in `N` belong to the extension of `N`. -/
theorem branches_mem (hS : Setting P C) (hN : Base P C θ' N) (hKN : K ∈ N)
    (hKc : IsCountableIn M.carrier K) (hG : IsGeneric P G) (hqN : GenFor P N G) (h𝒴 : 𝒴 ∈ N)
    (hζ : ζ ∈ names P K) (hs : ∀ ζ B, ZFSet.pair ζ B ∈ 𝒴 →
      B ∈ finSubsetsIn M.carrier (ZFSet.prod (names P K) (binPairs M.carrier))) :
    branches (M.extend P hG).carrier G (binPairs M.carrier) ζ 𝒴 ∈ genericSubmodel P N G := by
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hNG := hN.extend hS hG hqN
  have hCG := hN.conds_mem hS hG
  have hA := names_mem hN hKN
  have hpA := hN.model.trans (Model.prod_mem hN.model hA hN.pairs)
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hN.model hN.one_mem hA fun x hx ↦ (mem_names.mp hx).2
  have heG : val G E ∈ genericSubmodel P N G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨E, hE, hEn, rfl⟩
  have hT : trees (M.extend P hG).carrier ∈ genericSubmodel P N G := by
    convert model_dom_mem hNG (model_nodes_mem hNG hCG) using 1
    ext T
    rw [mem_dom]
    constructor
    · intro hT
      obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left (mem_trees.mp hT).2.2.1
      exact ⟨x, pair_mem_nodes.mpr ⟨hT, hx⟩⟩
    · exact fun ⟨x, hx⟩ ↦ (pair_mem_nodes.mp hx).1
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ ζ' B, ZFSet.pair ζ' B ∈ ρ 2 ∧ ζ' = ρ 1 ∧
      EvR (ρ 3) B (ρ 0) :=
    (PureDelta0.bex_pair_mem 2 ((PureDelta0.eq 1 3).and (pureDelta0_evR 5 0 2))).of_iff
      fun _ ↦ Iff.rfl
  refine hNG.sep (model_finSubsets_mem hNG (Model.prod_mem hNG hT (hN.sub hG hN.pairs))) hR
    [ζ, 𝒴, val G E] (by simp [heG, hN.sub hG h𝒴, hN.sub hG (hN.model.countable_subset hKN hKc
      (mem_names.mp hζ).1)]) fun t _ ↦ ?_
  have hB {B} (h : ZFSet.pair ζ B ∈ 𝒴) : EvR (val G E) B t ↔ Ev G B t :=
    evR_iff (hEv G hG) fun τ x hx ↦
      (ZFSet.pair_mem_prod.mp (((mem_finSubsetsIn_iff hpA).mp (hs ζ B h)).1 hx)).1
  constructor
  · rintro ⟨ζ', B, h, rfl, h'⟩
    exact ⟨B, h, (hB h).mp h'⟩
  · rintro ⟨B, h, h'⟩
    exact ⟨ζ, B, h, rfl, (hB h).mpr h'⟩

/-- The set of values of a set of names. -/
theorem exists_values {S : ZFSet.{u}} (hSM : S ∈ M.carrier) (hn : ∀ x ∈ S, IsName P.P x)
    (hG : IsGeneric P G) : ∃ R ∈ (M.extend P hG).carrier, ∀ x, x ∈ R ↔ ∃ π ∈ S, x = val G π := by
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  obtain ⟨θ, K, hK, hKl⟩ := exists_model_list (V := M.carrier) [P.one, S]
    (by simp [P.one_mem, hSM])
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hK (hKl _ (by simp)) (hKl S (by simp)) hn
  refine ⟨ran (val G E), ran_mem ⟨E, hK.trans hE, hEn, rfl⟩, fun x ↦ ?_⟩
  rw [mem_ran]
  constructor
  · rintro ⟨π, h⟩
    obtain ⟨π', hπ, h⟩ := (hEv G hG _).mp h
    exact ⟨π', hπ, (ZFSet.pair_inj.mp h).2⟩
  · rintro ⟨π, hπ, rfl⟩
    exact ⟨π, (hEv G hG _).mpr ⟨π, hπ, rfl⟩⟩

include hS hK hN hKN hU hg hG'

/-- The lower bound in one extension. -/
private theorem exists_lower_bound {S : ZFSet.{u}} (hSM : S ∈ M.carrier) (hSK : S ⊆ names P K)
    {a F : ℕ → ZFSet.{u}} {π : ℕ → ZFSet.{u}} (hπ : ∀ n, π n ∈ S)
    (hv : ∀ n, val G' (π n) = ZFSet.pair (a n) (F n))
    (hSv : ∀ x ∈ S, ∃ n, val G' x = ZFSet.pair (a n) (F n))
    (hc : ∀ n, ZFSet.pair (a n) (F n) ∈ conds (M.extend P hG'.generic).carrier)
    (ha : ∀ n, a n ⊆ a (n + 1)) (hF : ∀ n, F n ⊆ F (n + 1))
    (hgood : ∀ n, ∀ Z ∈ F n, ∀ Y ∈ genericSubmodel P N G',
      Y ⊆ fbr (M.extend P hG'.generic).carrier → Valid (M.extend P hG'.generic).carrier
        (genericSubmodel P K G') (Model.height M.carrier K) Z Y →
          ∀ E : ZFSet.{u}, Set.Finite {x | x ∈ E} →
            ∃ s ∈ Y, (∀ c ∈ s, c ∉ E) ∧ ∀ m, Free s (a m)) (hG : Suits P K N g G) :
    ∃ ρ ∈ conds (M.extend P hG.generic).carrier, ∀ x ∈ S, CondLe ρ (val G x) := by
  obtain ⟨hG, -, hqK, hqN⟩ := id hG
  have hag := Suits.agree ‹_› hG' hg
  have hG₁ := hG'.generic
  have hqK' := hG'.first
  have hqN' := hG'.second
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have : TransitiveModel (M.extend P hG₁).carrier := (M.extend P hG₁).model
  have hKG := hK.extend hS hG hqK
  have hKc := hK.model.elem.2.1
  have hh := hK.height hS hG hqK
  set δ := Model.height M.carrier K
  have hδN : δ ∈ N := by
    have := hN.model.sep hKN (PureDelta0.mem 0 1) [aleph1In M.carrier]
      (by simpa using hN.model.aleph1 hKN) fun _ _ ↦ Iff.rfl
    convert this using 1
    ext x
    exact ZFSet.mem_inter.trans ZFSet.mem_sep.symm
  have hAM := hN.model.trans (names_mem hN hKN)
  have hpAM := prod_mem hAM (binPairs_mem (V := M.carrier))
  obtain ⟨𝒴, h𝒴N, h𝒴⟩ := exists_codes hS hG hN hqN hKN hKc hU hδN
  have tr {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u})
      (hl : ∀ x ∈ l, x ∈ names P K) := hK.transfer hG hG₁ hag hR l hl
  have hC : C ∈ names P K := mem_names.mpr ⟨hK.name_mem, hS.name⟩
  have hπn (n) : π n ∈ names P K := hSK (hπ n)
  have hvG {x} (hx : x ∈ names P K) : val G x ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨x, (mem_names.mp hx).1, (mem_names.mp hx).2, rfl⟩
  have heq {x y} (hx : x ∈ names P K) (hy : y ∈ names P K) : val G x = val G y ↔
      val G' x = val G' y := tr (PureDelta0.eq 0 1) [x, y] (by simp [hx, hy])
  have hcG (n) : val G (π n) ∈ conds (M.extend P hG).carrier := by
    have := (tr (PureDelta0.mem 0 1) [π n, C] (by simp [hC, hπn n])).mpr
    rw [← hS.val_eq G hG]
    refine this ?_
    change val G' (π n) ∈ val G' C
    rw [hS.val_eq G' hG₁, hv]
    exact hc n
  have hpr (n) := exists_of_mem_conds (hcG n)
  choose b H hbH using hpr
  have hbc (n) : ZFSet.pair (b n) (H n) ∈ conds (M.extend P hG).carrier := hbH n ▸ hcG n
  have hle (n) : CondLe (ZFSet.pair (b (n + 1)) (H (n + 1))) (ZFSet.pair (b n) (H n)) := by
    have := (tr (pureDelta0_condLe 0 1) [π (n + 1), π n] (by simp [hπn])).mpr
    rw [← hbH, ← hbH]
    refine this ?_
    change CondLe (val G' (π (n + 1))) (val G' (π n))
    rw [hv, hv]
    exact condLe_pair.mpr ⟨ha n, hF n⟩
  have hbK (n) := hKG.unpair (hbH n ▸ hvG (hπn n))
  have hbs (n) := hKG.countable_subset (hbK n).1 (pair_mem_conds.mp (hbc n)).1.2.2
  have hHs (n) := hKG.countable_subset (hbK n).2 (pair_mem_conds.mp (hbc n)).2.1.2.2
  obtain ⟨R, hR, hRm⟩ := exists_values hSM (fun x hx ↦ (mem_names.mp (hSK hx)).2) hG
  have hex {x} (hx : x ∈ S) : ∃ n, val G x = ZFSet.pair (b n) (H n) := by
    obtain ⟨n, hn⟩ := hSv x hx
    exact ⟨n, by rw [← hbH, heq (hSK hx) (hπn n), hn, hv]⟩
  have hδ1 : δ ∈ aleph1In (M.extend P hG).carrier := by
    rw [hS.aleph1 G hG]
    exact hK.model.height_mem
  have hRi (x) : x ∈ R ↔ ∃ n, x = ZFSet.pair (b n) (H n) := by
    rw [hRm]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hex hx
    · rintro ⟨n, rfl⟩
      exact ⟨_, hπ n, (hbH n).symm⟩
  have hlev (n c) (hcb : c ∈ b n) : LevLe c δ := by
    have hcn := (pair_mem_conds.mp (hbc n)).1.2.1 hcb
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp hcn
    refine levLe_pair.mpr ?_
    rw [← hh]
    exact dom_subset_height hKG (mem_trees.mp hT).2 hx (hKG.unpair (hbs n hcb)).2
  have hgd (n Z) (hZ : Z ∈ H n) (E) (hE : E ∈ fins (M.extend P hG).carrier) :
      ∃ s ∈ fins (M.extend P hG).carrier, ZFSet.pair δ s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧
        ∀ m, Free s (b m) := by
    obtain ⟨ζ, hζK, hζn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp (hHs n hZ)
    have hζ := mem_names.mpr ⟨hζK, hζn⟩
    have hZ' : val G' ζ ∈ F n := by
      obtain ⟨a', F', h, h'⟩ := (tr (.bex_pair 0 (PureDelta0.mem 3 0)) [π n, ζ]
        (by simp [hζ, hπn n])).mp ⟨b n, H n, hbH n, hZ⟩
      change val G' (π n) = _ at h
      rw [hv] at h
      rw [(ZFSet.pair_inj.mp h).2]
      exact h'
    have hu : Used (conds (M.extend P hG₁).carrier) (val G' ζ) := ⟨_, hc n, _, _, rfl, hZ'⟩
    have hval := valid_branches hS hK hG hqK hG₁ hqK' hag hζ hu h𝒴
    have hYN := branches_mem hS hN hKN hKc hG₁ hqN' h𝒴N hζ fun ζ B h ↦ ((h𝒴 ζ B).mp h).2.1
    have hMV {z} (hz : z ∈ M.carrier) : z ∈ (M.extend P hG₁).carrier :=
      subset_genericExtension P hG₁.one_mem hz
    have hbp : binPairs M.carrier ⊆ binPairs (M.extend P hG₁).carrier := fun x hx ↦ by
      have hA {V : Set ZFSet.{u}} [TransitiveModel V] :
          ZFSet.prod (aleph1In V) (zfNat.{u} 2) ∈ V := prod_mem aleph1In_mem (zfNat_mem 2)
      obtain ⟨h, h'⟩ := (mem_powersetIn hA).mp hx
      refine (mem_powersetIn hA).mpr ⟨hMV h, ?_⟩
      rwa [hS.aleph1 G' hG₁]
    have hYf : branches (M.extend P hG₁).carrier G' (binPairs M.carrier) ζ 𝒴 ⊆
        fbr (M.extend P hG₁).carrier := fun t ht ↦ by
      obtain ⟨h, h'⟩ := (mem_finSubsetsIn_iff (prod_mem trees_mem (hMV binPairs_mem))).mp
        (ZFSet.sep_subset ht)
      refine mem_fbr.mpr ⟨fun c hc ↦ ?_, h'⟩
      obtain ⟨T, hT, x, hx, rfl⟩ := ZFSet.mem_prod.mp (h hc)
      exact ZFSet.pair_mem_prod.mpr ⟨hT, hbp hx⟩
    -- the image of the finite set `E`
    have hEx (c : {c // c ∈ E ∧ ∃ τ ∈ names P K, ∃ x, c = ZFSet.pair (val G τ) x}) := c.property.2
    choose τ hτ x hx using hEx
    have hfin : Finite {c // c ∈ E ∧ ∃ τ ∈ names P K, ∃ x, c = ZFSet.pair (val G τ) x} :=
      Set.Finite.to_subtype (s := {c | c ∈ E ∧ ∃ τ ∈ names P K, ∃ x, c = ZFSet.pair (val G τ) x})
        ((mem_fins.mp hE).2.subset fun _ h ↦ h.1)
    obtain ⟨E', -, -, hE'⟩ := exists_isFiniteIn_of_finite (M := (M.extend P hG₁).carrier)
      (Set.finite_range fun c ↦ ZFSet.pair (val G' (τ c)) (x c)) (by
        rintro _ ⟨c, rfl⟩
        have hcn := pair_mem_nodes.mp (hx c ▸ (mem_fins.mp hE).1 c.property.1)
        exact pair_mem ⟨_, TransitiveModel.trans hAM (hτ c), (mem_names.mp (hτ c)).2, rfl⟩
          (hMV (TransitiveModel.trans binPairs_mem (hS.tree_mem hG hcn.1 hcn.2))))
    obtain ⟨t', ht', htE, htf⟩ := hgood n _ hZ' _ hYN hYf hval E'
      ((Set.finite_range _).subset fun c hc ↦ (hE' c).mp hc)
    obtain ⟨-, B, hB, hBt'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨-, hBf, t, ht, hBt, htZ, -⟩ := (h𝒴 ζ B).mp hB
    have hBn {τ x} (h : ZFSet.pair τ x ∈ B) : τ ∈ names P K :=
      (ZFSet.pair_mem_prod.mp (((mem_finSubsetsIn_iff hpAM).mp hBf).1 h)).1
    refine ⟨t, ht, htZ, fun c hct hcE ↦ ?_, fun m c hct e he hec ↦ ?_⟩
    · obtain ⟨σ, z, hσB, rfl⟩ := (hBt c).mp hct
      let c' : {c // c ∈ E ∧ ∃ τ ∈ names P K, ∃ x, c = ZFSet.pair (val G τ) x} :=
        ⟨_, hcE, σ, hBn hσB, z, rfl⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hx c')
      refine htE _ ((hBt' _).mpr ⟨σ, z, hσB, rfl⟩) ((hE' _).mpr ⟨c', ?_⟩)
      change ZFSet.pair (val G' (τ c')) (x c') = _
      rw [← h₂, (heq (hBn hσB) (hτ c')).mp h₁]
    · obtain ⟨σ, z, hσB, rfl⟩ := (hBt c).mp hct
      obtain ⟨T, y, rfl, _, _, h, rfl, hyz⟩ := hec
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      have hyK := (hK.node hS hG hqK ((pair_mem_conds.mp (hbc m)).1.2.1 he) (hbs m he)).2
      obtain ⟨a', F', h, h'⟩ := (tr (.bex_pair 0 (PureDelta0.pair_mem 3 4 1))
        [π m, σ, check P.one y] (by simpa [hBn hσB, hπn m] using hK.check_mem hyK)).mp
          ⟨b m, H m, hbH m, by
            change ZFSet.pair (val G σ) (val G (check P.one y)) ∈ b m
            rwa [val_check hG.one_mem]⟩
      change val G' (π m) = _ at h
      change ZFSet.pair (val G' σ) (val G' (check P.one y)) ∈ a' at h'
      rw [hv] at h
      rw [val_check hG₁.one_mem, ← (ZFSet.pair_inj.mp h).1] at h'
      exact htf m _ ((hBt' _).mpr ⟨σ, z, hσB, rfl⟩) _ h' (nodeLe_pair.mpr ⟨rfl, hyz⟩)
  obtain ⟨Q, O, hQ, hQm, hOm⟩ := exists_lower (V := (M.extend P hG).carrier) hR hRi hbc
    (fun n ↦ (condLe_pair.mp (hle n)).1) hKG.elem.1 hKG.elem.2.1 hbs hHs hδ1 hlev hgd
  refine ⟨_, hQ, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hex hx
  rw [hn]
  exact condLe_pair.mpr ⟨fun c hc ↦ (hQm c).mpr ⟨n, hc⟩, fun c hc ↦ (hOm c).mpr ⟨n, hc⟩⟩

/-- **A common sequence.** A set of names in `K` which meets the dense sets with names in `K` in
one extension, and has a lower bound in each suitable extension. -/
theorem exists_common (hσ : σ ∈ names P K)
    (hσc : val G' σ ∈ conds (M.extend P hG'.generic).carrier) :
    ∃ S ∈ M.carrier, S ⊆ names P K ∧ σ ∈ S ∧
      (∀ x ∈ S, val G' x ∈ conds (M.extend P hG'.generic).carrier) ∧
      (∀ D ∈ genericSubmodel P K G', D ⊆ conds (M.extend P hG'.generic).carrier →
        (treePoset (M.extend P hG'.generic).carrier).IsDense D → ∃ x ∈ S, val G' x ∈ D) ∧
      ∀ G (hG : Suits P K N g G), ∃ ρ ∈ conds (M.extend P hG.generic).carrier,
        ∀ x ∈ S, CondLe ρ (val G x) := by
  have hG₁ := hG'.generic
  have hqK' := hG'.first
  have hqN' := hG'.second
  have : TransitiveModel (M.extend P hG₁).carrier := (M.extend P hG₁).model
  have hKc := hK.model.elem.2.1
  have hKM := hK.model.elem.1
  have hs : ({K} : ZFSet.{u}) ∈ N := hN.model.finite_mem hKN
    ((Set.finite_singleton K).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hKN
  have hKNG : genericSubmodel P K G' ∈ genericSubmodel P N G' :=
    (mem_genericSubmodel_iff P hG₁.one_mem).mpr ⟨_, genericSubmodelName_mem_model P hN.model
      hN.P_mem hN.one_mem hs (isCountableIn_singleton hKM) (ZFSet.mem_singleton.mpr rfl),
        isName_genericSubmodelName P K, rfl⟩
  obtain ⟨R, hR, a, F, h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := exists_valid_run (hK.extend hS hG₁ hqK')
    (hK.conds_mem hS hG₁) (hN.extend hS hG₁ hqN') hKNG hσc
      ((mem_genericSubmodel_iff P hG₁.one_mem).mpr
        ⟨σ, (mem_names.mp hσ).1, (mem_names.mp hσ).2, rfl⟩)
  rw [hK.height hS hG₁ hqK'] at h₇
  have hAN := names_mem hN hKN
  have hAM := hN.model.trans hAN
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hN.model hN.one_mem hAN
    fun x hx ↦ (mem_names.mp hx).2
  let S := ZFSet.sep (fun x ↦ ∃ y ∈ R, ZFSet.pair x y ∈ val G' E) (names P K)
  have hSm (x) : x ∈ S ↔ x ∈ names P K ∧ ∃ n, val G' x = ZFSet.pair (a n) (F n) := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun hx ↦ ⟨?_, ?_⟩
    · rintro ⟨y, hy, h⟩
      obtain ⟨x', -, h⟩ := (hEv G' hG₁ _).mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact (h₁ _).mp hy
    · exact fun h ↦ ⟨_, (h₁ _).mpr h, (hEv G' hG₁ _).mpr ⟨x, hx, rfl⟩⟩
  have hAV : names P K ∈ (M.extend P hG₁).carrier := subset_genericExtension P hG₁.one_mem hAM
  have hSV : S ∈ (M.extend P hG₁).carrier := sep_mem_of_definable (((PureDelta0.bex 1
    (PureDelta0.pair_mem 1 0 3)).toDefinable1 (M := (M.extend P hG₁).carrier) [R, val G' E]
      (by simpa [hR] using ⟨E, hN.model.trans hE, hEn, rfl⟩)).of_iff fun _ _ ↦ Iff.rfl) hAV
  have hSM : S ∈ M.carrier := by
    refine hS.countable G' hG₁ _ hAM S hSV ZFSet.sep_subset ?_
    refine isCountableIn_of_subset hSV (subset_genericExtension P hG₁.one_mem hKM)
      (fun x hx ↦ (mem_names.mp (ZFSet.sep_subset hx)).1) ?_
    obtain ⟨f, hf, h⟩ := hKc
    exact ⟨f, subset_genericExtension P hG₁.one_mem hf, h⟩
  have hn (n) : ∃ x ∈ S, val G' x = ZFSet.pair (a n) (F n) := by
    obtain ⟨x, hxK, hxn, hx⟩ := (mem_genericSubmodel_iff P hG₁.one_mem).mp (h₂ n).2
    exact ⟨x, (hSm x).mpr ⟨mem_names.mpr ⟨hxK, hxn⟩, n, hx⟩, hx⟩
  refine ⟨S, hSM, ZFSet.sep_subset, (hSm σ).mpr ⟨hσ, 0, h₃⟩, fun x hx ↦ ?_, fun D hD hDs hDd ↦ ?_,
    fun G hG ↦ ?_⟩
  · obtain ⟨-, n, h⟩ := (hSm x).mp hx
    rw [h]
    exact (h₂ n).1
  · obtain ⟨n, h⟩ := h₆ D hD hDs hDd
    obtain ⟨x, hx, h'⟩ := hn n
    exact ⟨x, hx, h' ▸ h⟩
  · choose π hπ hv using hn
    exact exists_lower_bound hS hK hN hKN hU hg hG' hSM ZFSet.sep_subset hπ hv
      (fun x hx ↦ ((hSm x).mp hx).2) (fun n ↦ (h₂ n).1) h₄ h₅ h₇ hG

end Common

end TopologyByExample.Forcing.NoNewReals
