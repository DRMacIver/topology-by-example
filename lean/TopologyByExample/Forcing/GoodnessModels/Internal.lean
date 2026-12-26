/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergentCompacta.Internal
public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.GoodnessModels.Links
import TopologyByExample.Forcing.GoodnessModels.Bounded
import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Good submodels

In a transitive model, a labelled set is a set `B` of pairs `((n, a), Y)`, where `a` is a subset of
the natural number `n`. Its section at a set `z` of natural numbers consists of the sets `Y` for
which some `((n, z ∩ n), Y)` belongs to `B`. The labels are the sets of natural numbers in a smaller
model, and the points are the members of the finite sets `Y`.

A submodel `K` is good if each section of a labelled set of `K` which has, for every index `H`, a
member in `K` without points in `w H`, also has a member in `K` which consists of hit points. For a
countable ordinal `δ` and a branch the points are patterns: finite parts `W ∩ k` of sets `W` of
countable ordinals. They are finite objects, so that the points of all generic extensions are the
same. The indices are the finite subsets `H` of `δ`; a pattern misses `H` if it says that `W` is
nonempty and disjoint from `H`. Only labelled sets are considered whose patterns can be extended by
information about any finite set.

* `GoodFor`, `goodFor_iff`: good submodels, and the good classes which they give;
* `combines_labels`: finitely many labels in a model are combined in one label;
* `Extendable`, `GoodAt`, `GoodAt.exists_shows`: good submodels at a countable ordinal;
* `exists_infinite_of_goodAt`, `noVanishingTracesIn_of_goodAt`: for a sequence of nonempty traces in
  a good submodel some countable ordinal belongs to infinitely many terms;
* `exists_interval_of_goodAt`: for a function in a good submodel some interval of natural numbers is
  contained in the set at the height of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting
open FilterMiller (de en de_en en_de)
open TopologyByExample.Forcing (isOrdinal_omega)

variable {ι : Type*} {w : ι → Set ZFSet.{u}} {hit Z : Set ZFSet.{u}}
variable {B K O V Y e h s v z z' δ θ : ZFSet.{u}}

/-! ### Labelled sets -/

/-- The section of a labelled set at a set of natural numbers. -/
def zsect (B z : ZFSet.{u}) : Set ZFSet.{u} :=
  {Y | ∃ n : ℕ, ZFSet.pair (ZFSet.pair (zfNat n) (z ∩ zfNat n)) Y ∈ B}

/-- The label given by a set of natural numbers. -/
noncomputable def labelOf (z : ZFSet.{u}) : Label := by
  classical exact fun n ↦ decide (zfNat n ∈ z)

theorem labelOf_eq_true {n : ℕ} : labelOf z n = true ↔ zfNat n ∈ z := by
  simp [labelOf]

theorem start_labelOf_eq_iff {n : ℕ} :
    start (labelOf z) n = start (labelOf z') n ↔ z ∩ zfNat n = z' ∩ zfNat n := by
  rw [start_eq_iff]
  constructor
  · intro h
    ext x
    rw [ZFSet.mem_inter, ZFSet.mem_inter]
    refine and_congr_left fun hx ↦ ?_
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n))
    rw [← labelOf_eq_true, ← labelOf_eq_true, h m (zfNat_mem_iff.mp hx)]
  · intro h m hm
    have h1 := zfNat_mem_iff.{u}.mpr hm
    have h2 : zfNat m ∈ z ↔ zfNat m ∈ z' := by
      simpa [ZFSet.mem_inter, h1] using ZFSet.ext_iff.mp h (zfNat m)
    rw [Bool.eq_iff_iff, labelOf_eq_true, labelOf_eq_true, h2]

/-- The labelled set coded by `B`, where only the finite sets in `K` are considered. -/
def decode (K B : ZFSet.{u}) : Set (List Bool × Finset ZFSet.{u}) :=
  {q | ∃ z, start (labelOf z) q.1.length = q.1 ∧ ∃ Y ∈ K, (∀ y, y ∈ Y ↔ y ∈ q.2) ∧
    ZFSet.pair (ZFSet.pair (zfNat q.1.length) (z ∩ zfNat q.1.length)) Y ∈ B}

theorem mem_sect_decode {T : Finset ZFSet.{u}} :
    T ∈ sect (decode K B) (labelOf z) ↔ ∃ Y ∈ K, Y ∈ zsect B z ∧ ∀ y, y ∈ Y ↔ y ∈ T := by
  have hl (n : ℕ) : (start (labelOf z) n).length = n := by simp [start]
  constructor
  · rintro ⟨n, z', h1, Y, hY, h2, h3⟩
    simp only [hl] at h1 h3
    exact ⟨Y, hY, ⟨n, start_labelOf_eq_iff.mp h1 ▸ h3⟩, h2⟩
  · rintro ⟨Y, hY, ⟨n, h1⟩, h2⟩
    exact ⟨n, z, by simp only [hl], Y, hY, h2, by simpa only [hl] using h1⟩

/-- Let `B` be a labelled set in `𝓑` and in `K`, and let `z` be a label in `Z`. If for each index
`H` the section at `z` has a finite member in `K` without points in `w H`, then it has a finite
member in `K` which consists of hit points. -/
def GoodFor (K : ZFSet.{u}) (𝓑 Z : Set ZFSet.{u}) (w : ι → Set ZFSet.{u}) (hit : Set ZFSet.{u}) :
    Prop :=
  ∀ B ∈ K, B ∈ 𝓑 → ∀ z ∈ Z,
    (∀ H, ∃ Y ∈ K, Y ∈ zsect B z ∧ {y | y ∈ Y}.Finite ∧ ∀ y ∈ Y, y ∉ w H) →
      ∃ Y ∈ K, Y ∈ zsect B z ∧ {y | y ∈ Y}.Finite ∧ ∀ y ∈ Y, y ∈ hit

private theorem exists_sect_iff {p : ZFSet.{u} → Prop} :
    (∃ T ∈ sect (decode K B) (labelOf z), ∀ y ∈ T, p y) ↔
      ∃ Y ∈ K, Y ∈ zsect B z ∧ {y | y ∈ Y}.Finite ∧ ∀ y ∈ Y, p y := by
  constructor
  · rintro ⟨T, hT, h⟩
    obtain ⟨Y, hY, h1, h2⟩ := mem_sect_decode.mp hT
    exact ⟨Y, hY, h1, T.finite_toSet.subset fun y hy ↦ (h2 y).mp hy, fun y hy ↦ h y ((h2 y).mp hy)⟩
  · rintro ⟨Y, hY, h1, h2, h3⟩
    exact ⟨h2.toFinset, mem_sect_decode.mpr ⟨Y, hY, h1, fun y ↦ h2.mem_toFinset.symm⟩,
      fun y hy ↦ h3 y (h2.mem_toFinset.mp hy)⟩

/-- A submodel is good if and only if the class of its labelled sets is good. -/
theorem goodFor_iff {𝓑 : Set ZFSet.{u}} : GoodFor K 𝓑 Z w hit ↔
    GoodClass (labelOf '' Z) (decode K '' {B | B ∈ K ∧ B ∈ 𝓑}) w hit := by
  simp only [GoodFor, GoodClass, Clusters, forall_mem_image, mem_ofPred_eq, and_imp]
  refine forall₃_congr fun B _ _ ↦ forall₂_congr fun z _ ↦
    imp_congr (forall_congr' fun H ↦ ?_) ?_
  · exact exists_sect_iff.symm
  · exact exists_sect_iff.symm

/-! ### Labels in a model -/

/-- Finitely many labels in a transitive model are combined in one label in the model. -/
theorem combines_labels {M : Set ZFSet.{u}} [TransitiveModel M] :
    Proposal.Combines (labelOf '' {z | z ∈ M ∧ z ⊆ ZFSet.omega}) := by
  intro n y hy
  induction n with
  | zero => exact ⟨_, ⟨∅, ⟨empty_mem M, ZFSet.empty_subset _⟩, rfl⟩, by simp⟩
  | succ n ih =>
    obtain ⟨_, ⟨z, ⟨hz, hzω⟩, rfl⟩, hzy⟩ := ih fun i hi ↦ hy i (by omega)
    obtain ⟨a, ⟨ha, haω⟩, hay⟩ := hy n (by omega)
    have hω : ZFSet.omega.{u} ∈ M := omega_mem
    let z' := ZFSet.sep (fun x ↦ ∃ i m : ℕ, de ℕ x = Nat.pair i m ∧
      ((i = n ∧ ∃ y ∈ a, de ℕ y = m) ∨ (i ≠ n ∧ x ∈ z))) ZFSet.omega
    have hz' : z' ∈ M := sep_mem_of_definable (by tvdef) hω
    have hi (i m : ℕ) : labelOf z' (Nat.pair i m) = true ↔
        (i = n ∧ zfNat m ∈ a) ∨ (i ≠ n ∧ zfNat (Nat.pair i m) ∈ z) := by
      have h1 (k : ℕ) : de ℕ (zfNat.{u} k) = k := de_en k
      rw [labelOf_eq_true, ZFSet.mem_sep, and_iff_right (zfNat_mem_omega _), h1]
      have h2 (m : ℕ) : (∃ y ∈ a, de ℕ y = m) ↔ zfNat m ∈ a := by
        refine ⟨?_, fun h ↦ ⟨_, h, h1 m⟩⟩
        rintro ⟨y, hy, rfl⟩
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (haω hy)
        rwa [h1]
      constructor
      · rintro ⟨i', m', h, h'⟩
        obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h
        rwa [h2] at h'
      · exact fun h ↦ ⟨i, m, rfl, by rwa [h2]⟩
    refine ⟨_, ⟨z', ⟨hz', ZFSet.sep_subset⟩, rfl⟩, fun i hin ↦ funext fun m ↦ ?_⟩
    rw [column, Bool.eq_iff_iff, hi]
    by_cases h : i = n
    · subst h
      rw [← hay, labelOf_eq_true]
      simp
    · rw [← hzy i (by omega), column, labelOf_eq_true]
      simp [h]

/-! ### Patterns -/

/-- The finite subsets of a set. -/
def fins (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ {x | x ∈ F}.Finite) (ZFSet.powerset A)

theorem mem_fins {A F : ZFSet.{u}} : F ∈ fins A ↔ F ⊆ A ∧ {x | x ∈ F}.Finite := by
  rw [fins, ZFSet.mem_sep, ZFSet.mem_powerset]

theorem fins_eq {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}} (hA : A ∈ N) :
    fins A = b3FinSubsetsIn N A := by
  ext F
  rw [mem_fins]
  exact ⟨fun h ↦ fin_of_subset hA h.2 h.1,
    fun h ↦ ⟨fin_subset hA h, CccPrecaliber.finite_of_mem_fin hA h⟩⟩

theorem fins_mem {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}} (hA : A ∈ N) :
    fins A ∈ N := fins_eq hA ▸ b3FinSubsetsIn_mem hA

/-- The stems `(n, a)`, where `a` is a finite set of natural numbers. -/
def stemSet : ZFSet.{u} := ZFSet.prod ZFSet.omega (fins ZFSet.omega)

/-- A pattern `(k, t)` consists of a finite subset `k` of `O` and a subset `t` of `k`. It describes
the sets `W` with `W ∩ k = t`. -/
def patterns (O : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun k t ↦ t ⊆ k) (fins O) (fins O)

/-- The pairs of a stem and a finite set of patterns. -/
def items (O : ZFSet.{u}) : ZFSet.{u} := ZFSet.prod stemSet (fins (patterns O))

theorem mem_patterns {k t : ZFSet.{u}} : ZFSet.pair k t ∈ patterns O ↔ k ∈ fins O ∧ t ⊆ k := by
  refine pair_mem_pairSep.trans ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
  obtain ⟨h1, h2⟩ := mem_fins.mp h.1
  exact mem_fins.mpr ⟨fun _ hx ↦ h1 (h.2 hx), h2.subset fun _ hx ↦ h.2 hx⟩

/-- The pattern `y` describes nonempty sets which contain no element of `H`. -/
def Misses (O H y : ZFSet.{u}) : Prop :=
  ∃ k ∈ fins O, ∃ t ∈ fins O, y = ZFSet.pair k t ∧ (∀ x ∈ H, x ∈ k ∧ x ∉ t) ∧ ∃ x ∈ t, x ∈ k

/-- The pattern `y'` extends the pattern `y` by information about the elements of `H`. -/
def Grows (O H y' y : ZFSet.{u}) : Prop :=
  ∃ k ∈ fins O, ∃ t ∈ fins O, ∃ k' ∈ fins O, ∃ t' ∈ fins O, y = ZFSet.pair k t ∧
    y' = ZFSet.pair k' t' ∧ k' = k ∪ H ∧ ∀ x ∈ k, x ∈ t' ↔ x ∈ t

/-- The pattern `y` shows that the sets which it describes hit `δ`, for the indexing `e` and the
sets of numbers coded by `h`. -/
def Shows (O e h δ y : ZFSet.{u}) : Prop :=
  ∃ k ∈ fins O, ∃ t ∈ fins O, y = ZFSet.pair k t ∧ HitsAt ZFSet.omega O e h k t δ

/-- A labelled set of finite sets of patterns, each of which can be extended by information about
any finite set. -/
structure Extendable (O B : ZFSet.{u}) : Prop where
  /-- The members are pairs of a stem and a finite set of patterns. -/
  subset : B ⊆ items O
  /-- The patterns can be extended. -/
  grow : ∀ s Y, ZFSet.pair s Y ∈ B → ∀ H ∈ fins O, ∃ Y', ZFSet.pair s Y' ∈ B ∧
    ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y

/-- The submodel `K` is good at `δ` for the branch with the sets of numbers coded by `h`. -/
def GoodAt (K : ZFSet.{u}) (Z : Set ZFSet.{u}) (O e h δ : ZFSet.{u}) : Prop :=
  GoodFor K {B | Extendable O B} Z (fun H : {H // H ∈ fins δ} ↦ {y | ¬Misses O H.val y})
    {y | Shows O e h δ y}

/-- The sets which are needed to speak about patterns belong to `K`. -/
structure Rich (O K : ZFSet.{u}) : Prop where
  /-- The set of countable ordinals. -/
  base : O ∈ K
  /-- Its finite subsets. -/
  fins : fins O ∈ K
  /-- The stems. -/
  stems : stemSet ∈ K
  /-- The finite sets of patterns. -/
  sets : GoodnessModels.fins (patterns O) ∈ K
  /-- The pairs of stems and finite sets of patterns. -/
  items : items O ∈ K

theorem Shows.hits {δ k t : ZFSet.{u}} (he : IsIndexing O e) (hδ : δ ∈ O)
    (hy : Shows O e h δ (ZFSet.pair k t)) {W : Set ZFSet.{u}} (hW : W ⊆ {x | x ∈ O})
    (ht : ∀ x ∈ k, x ∈ t ↔ x ∈ W) (htk : t ⊆ k) :
    Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) W δ := by
  obtain ⟨k', -, t', -, h1, h2⟩ := hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  have h3 := (hitsAt_iff he hδ).mp h2
  have h4 : {x | x ∈ t} = W ∩ {x | x ∈ k} :=
    Set.ext fun x ↦ ⟨fun hx ↦ ⟨(ht x (htk hx)).mp hx, htk hx⟩, fun hx ↦ (ht x hx.2).mpr hx.1⟩
  rw [h4] at h3
  exact h3.hits hW

section Sequences

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The set `s` is a stem for the label `z`. -/
def StemOf (z s : ZFSet.{u}) : Prop := ∃ n : ℕ, s = ZFSet.pair (zfNat n) (z ∩ zfNat n)

theorem mem_zsect : Y ∈ zsect B z ↔ ∃ s, StemOf z s ∧ ZFSet.pair s Y ∈ B :=
  ⟨fun ⟨n, h⟩ ↦ ⟨_, ⟨n, rfl⟩, h⟩, fun ⟨_, ⟨n, rfl⟩, h⟩ ↦ ⟨n, h⟩⟩

theorem finite_zfNat (n : ℕ) : {x | x ∈ zfNat.{u} n}.Finite := by
  induction n with
  | zero => simp [zfNat]
  | succ n ih =>
    refine (ih.insert (zfNat n)).subset fun x hx ↦ ?_
    exact ZFSet.mem_insert_iff.mp hx

theorem zfNat_subset_omega (n : ℕ) : zfNat.{u} n ⊆ ZFSet.omega :=
  isOrdinal_omega.isTransitive _ (zfNat_mem_omega n)

/-- The stems of a label belong to each submodel. -/
theorem StemOf.mem (hK : Model N θ K) {x : ZFSet.{u}} (hx : x ∈ K) (h : StemOf z s) : s ∈ K := by
  obtain ⟨n, rfl⟩ := h
  have hω := hK.countable_subset (hK.omega_mem hx) isCountableIn_omega
  refine hK.pair (hω (zfNat_mem_omega n)) (hK.finite_mem hx ((finite_zfNat n).subset
    fun y hy ↦ (ZFSet.mem_inter.mp hy).2) fun y hy ↦ ?_)
  exact hω (zfNat_subset_omega n (ZFSet.mem_inter.mp hy).2)

/-- The height of a submodel is contained in it. -/
theorem fins_height_subset (hK : Model N θ K) {x H : ZFSet.{u}} (hx : x ∈ K)
    (hH : H ∈ fins (Model.height N K)) : H ∈ K :=
  hK.finite_mem hx (mem_fins.mp hH).2 fun _ h ↦
    (ZFSet.mem_inter.mp ((mem_fins.mp hH).1 h)).1

/-- If a section of a labelled set of the submodel has a member whose patterns miss `H`, then it has
such a member in the submodel. -/
theorem exists_misses_mem (hK : Model N θ K) (hR : Rich O K) (hB : B ∈ K) (hBO : B ⊆ items O)
    {H : ZFSet.{u}} (hH : H ∈ K) (h : ∃ Y ∈ zsect B z, ∀ y ∈ Y, Misses O H y) :
    ∃ Y ∈ K, Y ∈ zsect B z ∧ ∀ y ∈ Y, Misses O H y := by
  obtain ⟨Y, hY, h1⟩ := h
  obtain ⟨s, hs, hsY⟩ := mem_zsect.mp hY
  have hsK := hs.mem hK hB
  obtain ⟨Y', hY', -, h2, h3⟩ := hK.witness hR.sets
    (P := fun Y ↦ ZFSet.pair s Y ∈ B ∧ ∀ y ∈ Y, Misses O H y)
    (R := fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 ∧ ∀ y ∈ ρ 0, ∃ k ∈ ρ 3, ∃ t ∈ ρ 3,
      y = ZFSet.pair k t ∧ (∀ x ∈ ρ 4, x ∈ k ∧ x ∉ t) ∧ ∃ x ∈ t, x ∈ k) (by bounded)
    [s, B, fins O, H] (by simp [hsK, hB, hR.fins, hH]) (fun _ _ ↦ Iff.rfl)
    ⟨Y, (ZFSet.pair_mem_prod.mp (hBO hsY)).2, hsY, h1⟩
  exact ⟨Y', hY', mem_zsect.mpr ⟨s, hs, h2⟩, h3⟩

/-- For good submodels it is enough to consider members of the sections in the model. -/
theorem GoodAt.exists_shows (hK : Model N θ K) (hR : Rich O K)
    (hgood : GoodAt K Z O e h (Model.height N K)) (hB : B ∈ K) (hBe : Extendable O B) (hz : z ∈ Z)
    (hc : ∀ H ∈ fins (Model.height N K), ∃ Y ∈ zsect B z, ∀ y ∈ Y, Misses O H y) :
    ∃ Y ∈ K, Y ∈ zsect B z ∧ ∀ y ∈ Y, Shows O e h (Model.height N K) y := by
  obtain ⟨Y, h1, h2, -, h3⟩ := hgood B hB hBe z hz fun H ↦ by
    obtain ⟨Y, h1, h2, h3⟩ := exists_misses_mem hK hR hB hBe.subset
      (fins_height_subset hK hB H.property) (hc H.val H.property)
    obtain ⟨n, hn⟩ := h2
    exact ⟨Y, h1, ⟨n, hn⟩, (mem_fins.mp (ZFSet.pair_mem_prod.mp (hBe.subset hn)).2).2,
      fun y hy ↦ not_not_intro (h3 y hy)⟩
  exact ⟨Y, h1, h2, h3⟩

theorem empty_mem_fins {A : ZFSet.{u}} : ∅ ∈ fins A := mem_fins.mpr ⟨ZFSet.empty_subset _, by simp⟩

theorem union_mem_fins {A F F' : ZFSet.{u}} (h : F ∈ fins A) (h' : F' ∈ fins A) :
    F ∪ F' ∈ fins A := by
  rw [mem_fins] at *
  refine ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h.1 ·) (h'.1 ·),
    (h.2.union h'.2).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩

theorem singleton_mem_fins {A x : ZFSet.{u}} (hx : x ∈ A) : {x} ∈ fins A :=
  mem_fins.mpr ⟨fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx, by simp⟩

/-- For a sequence of nonempty traces in a good submodel some countable ordinal belongs to
infinitely many terms. -/
theorem exists_infinite_of_goodAt (hK : Model N θ K) (hR : Rich (aleph1In N) K) (hZ : Z.Nonempty)
    (he : IsIndexing (aleph1In N) e) (hgood : GoodAt K Z (aleph1In N) e h (Model.height N K))
    {w : ZFSet.{u}} (hw : w ∈ K) (hne : ∀ j, (row (aleph1In N) w j).Nonempty)
    (htr : ∀ j, IsTraceBy (aleph1In N) e h (row (aleph1In N) w j)) :
    ∃ γ ∈ aleph1In N, {j | ZFSet.pair (zfNat j) γ ∈ w}.Infinite := by
  obtain ⟨z, hz⟩ := hZ
  set O := aleph1In N with hO
  set δ := Model.height N K with hδ'
  have hδ : δ ∈ O := hK.height_mem
  have hω := hK.omega_mem hw
  have hωK := hK.countable_subset hω isCountableIn_omega
  have h0 : (∅ : ZFSet.{u}) ∈ K := hωK ZFSet.omega_zero
  let t : ZFSet.{u} := ZFSet.pair ∅ ∅
  have ht : t ∈ K := hK.pair h0 h0
  by_contra! hno
  replace hno {γ : ZFSet.{u}} (hγ : γ ∈ O) : {j | ZFSet.pair (zfNat j) γ ∈ w}.Finite := by
    simpa using hno γ hγ
  refine (hno hδ).not_infinite (infinite_of_not_bddAbove fun ⟨m, hm⟩ ↦ ?_)
  -- the patterns of the terms after `m`
  let P (q : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, zfNat m ∈ j ∧ ∃ k ∈ fins O, ∃ a ∈ fins O,
    ∃ Y ∈ fins (patterns O), q = ZFSet.pair t Y ∧ (∃ y ∈ Y, y = ZFSet.pair k a) ∧
      (∀ y ∈ Y, y = ZFSet.pair k a) ∧ a ⊆ k ∧ ∀ x ∈ k, x ∈ a ↔ ZFSet.pair j x ∈ w
  have hB : ZFSet.sep P (items O) ∈ K := hK.sep hR.items
    (R := fun ρ ↦ ∃ j ∈ ρ 1, ρ 2 ∈ j ∧ ∃ k ∈ ρ 3, ∃ a ∈ ρ 3, ∃ Y ∈ ρ 4, ρ 0 = ZFSet.pair (ρ 5) Y ∧
      (∃ y ∈ Y, y = ZFSet.pair k a) ∧ (∀ y ∈ Y, y = ZFSet.pair k a) ∧ a ⊆ k ∧
        ∀ x ∈ k, x ∈ a ↔ ZFSet.pair j x ∈ ρ 6) (by bounded)
    [ZFSet.omega, zfNat m, fins O, fins (patterns O), t, w]
    (by simp [hω, hωK (zfNat_mem_omega m), hR.fins, hR.sets, ht, hw]) fun _ _ ↦ Iff.rfl
  let a (j : ℕ) (k : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ZFSet.pair (zfNat j) x ∈ w) k
  have hBs {s Y : ZFSet.{u}} : ZFSet.pair s Y ∈ ZFSet.sep P (items O) ↔ s = t ∧ ∃ j > m,
      ∃ k ∈ fins O, Y = {ZFSet.pair k (a j k)} := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, j, hj, hmj, k, hk, b, hb, Y', -, h1, ⟨y, hy, h2⟩, h3, h4, h5⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      have h6 : b = a j k := ZFSet.ext fun x ↦ ZFSet.mem_sep.trans
        ⟨fun h ↦ (h5 x h.1).mpr h.2, fun h ↦ ⟨h4 h, (h5 x (h4 h)).mp h⟩⟩ |>.symm
      refine ⟨rfl, j, zfNat_mem_iff.mp hmj, k, hk, ZFSet.ext fun x ↦ ?_⟩
      rw [ZFSet.mem_singleton, ← h6]
      exact ⟨h3 x, fun h ↦ h ▸ h2 ▸ hy⟩
    · rintro ⟨rfl, j, hj, k, hk, rfl⟩
      have h1 : a j k ⊆ k := ZFSet.sep_subset
      have h2 := mem_patterns.mpr ⟨hk, h1⟩
      have h3 := singleton_mem_fins h2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, empty_mem_fins⟩,
        h3⟩, zfNat j, zfNat_mem_omega j, zfNat_mem_iff.mpr hj, k, hk, a j k,
          mem_fins.mpr ⟨fun x hx ↦ (mem_fins.mp hk).1 (h1 hx),
            (mem_fins.mp hk).2.subset fun x hx ↦ h1 hx⟩, _, h3, rfl,
          ⟨_, ZFSet.mem_singleton.mpr rfl, rfl⟩, fun y hy ↦ ZFSet.mem_singleton.mp hy, h1,
          fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
  have hsub {j : ℕ} {k : ZFSet.{u}} (hk : k ∈ fins O) : a j k ∈ fins O :=
    (pair_mem_pairSep.mp (mem_patterns.mpr ⟨hk, ZFSet.sep_subset⟩)).2.1
  have hst : StemOf z t := ⟨0, by
    have h1 : z ∩ zfNat 0 = ∅ := by
      ext x
      simp [zfNat]
    rw [h1]
    rfl⟩
  have hhO : δ ⊆ O := fun x hx ↦ (ZFSet.mem_inter.mp hx).2
  obtain ⟨Y, -, hY, hhit⟩ := hgood.exists_shows hK hR hB ⟨ZFSet.sep_subset, fun s Y hY H hH ↦ by
      obtain ⟨rfl, j, hj, k, hk, rfl⟩ := hBs.mp hY
      have hk' := union_mem_fins hk hH
      refine ⟨_, hBs.mpr ⟨rfl, j, hj, k ∪ H, hk', rfl⟩, fun y hy ↦
        ⟨_, ZFSet.mem_singleton.mpr rfl, k, hk, _, hsub hk, _, hk', _, hsub hk', rfl,
          ZFSet.mem_singleton.mp hy, rfl, fun x hx ↦ ?_⟩⟩
      rw [ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right hx,
        and_iff_right (ZFSet.mem_union.mpr (.inl hx))]⟩ hz fun H hH ↦ by
    obtain ⟨n, hn⟩ := ((mem_fins.mp hH).2.biUnion fun η hη ↦
      hno (hhO ((mem_fins.mp hH).1 hη))).bddAbove
    obtain ⟨x, hx, hxw⟩ := hne (max m n + 1)
    have hk : H ∪ {x} ∈ fins O := union_mem_fins (mem_fins.mpr
      ⟨fun y hy ↦ hhO ((mem_fins.mp hH).1 hy), (mem_fins.mp hH).2⟩) (singleton_mem_fins hx)
    have hxk : x ∈ H ∪ {x} := ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))
    refine ⟨_, mem_zsect.mpr ⟨t, hst, hBs.mpr ⟨rfl, max m n + 1, by omega, _, hk, rfl⟩⟩,
      fun y hy ↦ ⟨_, hk, _, hsub hk, ZFSet.mem_singleton.mp hy, fun η hη ↦
        ⟨ZFSet.mem_union.mpr (.inl hη), fun h1 ↦ ?_⟩, x, ZFSet.mem_sep.mpr ⟨hxk, hxw⟩, hxk⟩⟩
    have h2 : max m n + 1 ≤ n := hn (mem_biUnion (x := η) hη (ZFSet.mem_sep.mp h1).2)
    omega
  obtain ⟨s, -, hY⟩ := mem_zsect.mp hY
  obtain ⟨-, j, hj, k, hk, rfl⟩ := hBs.mp hY
  have h1 := (hhit _ (ZFSet.mem_singleton.mpr rfl)).hits he hδ (W := row O w j) (fun x hx ↦ hx.1)
    (fun x hx ↦ ZFSet.mem_sep.trans ⟨fun h ↦ ⟨(mem_fins.mp hk).1 hx, h.2⟩, fun h ↦ ⟨hx, h.2⟩⟩)
      ZFSet.sep_subset
  exact absurd (hm ((htr j).mem_of_hits δ hδ h1).2) (by omega)

/-- The natural numbers as points: for a function `f` on the natural numbers in a good submodel
there is an interval `[a, f a)` such that the numbers of all its elements among the predecessors of
the height belong to the set of numbers at the height. -/
theorem exists_interval_of_goodAt (hK : Model N θ K) (hR : Rich (aleph1In N) K) (hZ : Z.Nonempty)
    (he : IsIndexing (aleph1In N) e) (hgood : GoodAt K Z (aleph1In N) e h (Model.height N K))
    {f : ZFSet.{u}} (hf : f ∈ K) (hff : ∀ a, ∃ b, ZFSet.pair (zfNat a) (zfNat b) ∈ f) :
    ∃ a b, ZFSet.pair (zfNat a) (zfNat b) ∈ f ∧ ∀ n, a ≤ n → n < b →
      ZFSet.pair (Model.height N K) (zfNat (idx e (Model.height N K) (zfNat n))) ∈ h := by
  obtain ⟨z, hz⟩ := hZ
  set O := aleph1In N with hO
  set δ := Model.height N K with hδ'
  have hδ : δ ∈ O := hK.height_mem
  have hω := hK.omega_mem hf
  have hωK := hK.countable_subset hω isCountableIn_omega
  have h0 : (∅ : ZFSet.{u}) ∈ K := hωK ZFSet.omega_zero
  have hωO : ZFSet.omega.{u} ⊆ O := omega_subset_aleph1In
  have hhO : δ ⊆ O := fun x hx ↦ (ZFSet.mem_inter.mp hx).2
  have hnδ (n : ℕ) : zfNat n ∈ δ :=
    ZFSet.mem_inter.mpr ⟨hωK (zfNat_mem_omega n), hωO (zfNat_mem_omega n)⟩
  let t : ZFSet.{u} := ZFSet.pair ∅ ∅
  have ht : t ∈ K := hK.pair h0 h0
  let P (q : ZFSet.{u}) : Prop := ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ f ∧
    ∃ k ∈ fins O, ∃ Y ∈ fins (patterns O), q = ZFSet.pair t Y ∧
      (∀ y ∈ Y, ∃ n ∈ b, n ∉ a ∧ ∃ c ∈ fins O, y = ZFSet.pair k c ∧ c ⊆ k ∧
        ∀ x ∈ k, x ∈ c ↔ x = n) ∧
      ∀ n ∈ b, n ∉ a → ∃ y ∈ Y, ∃ c ∈ fins O, y = ZFSet.pair k c ∧ c ⊆ k ∧
        ∀ x ∈ k, x ∈ c ↔ x = n
  have hB : ZFSet.sep P (items O) ∈ K := hK.sep hR.items
    (R := fun ρ ↦ ∃ a ∈ ρ 1, ∃ b ∈ ρ 1, ZFSet.pair a b ∈ ρ 2 ∧ ∃ k ∈ ρ 3, ∃ Y ∈ ρ 4,
      ρ 0 = ZFSet.pair (ρ 5) Y ∧ (∀ y ∈ Y, ∃ n ∈ b, n ∉ a ∧ ∃ c ∈ ρ 3, y = ZFSet.pair k c ∧ c ⊆ k ∧
        ∀ x ∈ k, x ∈ c ↔ x = n) ∧ ∀ n ∈ b, n ∉ a → ∃ y ∈ Y, ∃ c ∈ ρ 3, y = ZFSet.pair k c ∧ c ⊆ k ∧
          ∀ x ∈ k, x ∈ c ↔ x = n) (by bounded)
    [ZFSet.omega, f, fins O, fins (patterns O), t] (by simp [hω, hf, hR.fins, hR.sets, ht])
      fun _ _ ↦ Iff.rfl
  let c (n : ℕ) (k : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (· = zfNat n) k
  let S (a b : ℕ) (k : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun y ↦ ∃ n, a ≤ n ∧ n < b ∧ y = ZFSet.pair k (c n k)) (patterns O)
  have hc {n : ℕ} {k b : ZFSet.{u}} (h1 : b ⊆ k) (h2 : ∀ x ∈ k, x ∈ b ↔ x = zfNat n) :
      b = c n k := ZFSet.ext fun x ↦ (ZFSet.mem_sep.trans
    ⟨fun h ↦ (h2 x h.1).mpr h.2, fun h ↦ ⟨h1 h, (h2 x (h1 h)).mp h⟩⟩).symm
  have hcp {n : ℕ} {k : ZFSet.{u}} (hk : k ∈ fins O) : ZFSet.pair k (c n k) ∈ patterns O :=
    mem_patterns.mpr ⟨hk, ZFSet.sep_subset⟩
  have hcf {n : ℕ} {k : ZFSet.{u}} (hk : k ∈ fins O) : c n k ∈ fins O :=
    (pair_mem_pairSep.mp (hcp hk)).2.1
  have hS {a b : ℕ} {k y : ZFSet.{u}} (hk : k ∈ fins O) :
      y ∈ S a b k ↔ ∃ n, a ≤ n ∧ n < b ∧ y = ZFSet.pair k (c n k) :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨_, _, _, h⟩ ↦ h ▸ hcp hk)
  have hBs {s Y : ZFSet.{u}} : ZFSet.pair s Y ∈ ZFSet.sep P (items O) ↔ s = t ∧ ∃ a b : ℕ,
      ZFSet.pair (zfNat a) (zfNat b) ∈ f ∧ ∃ k ∈ fins O, Y = S a b k := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, a, ha, b, hb, hab, k, hk, Y', -, h1, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      refine ⟨rfl, a, b, hab, k, hk, ZFSet.ext fun y ↦ Iff.trans ⟨fun hy ↦ ?_, ?_⟩ (hS hk).symm⟩
      · obtain ⟨n, hn, hna, c', -, rfl, h4, h5⟩ := h2 y hy
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega b hn)
        exact ⟨n, not_lt.mp fun h ↦ hna (zfNat_mem_iff.mpr h), zfNat_mem_iff.mp hn, by
          rw [hc h4 h5]⟩
      · rintro ⟨n, h4, h5, rfl⟩
        obtain ⟨y, hy, c', -, rfl, h6, h7⟩ := h3 _ (zfNat_mem_iff.mpr h5) fun h ↦
          (zfNat_mem_iff.mp h).not_ge h4
        exact hc h6 h7 ▸ hy
    · rintro ⟨rfl, a, b, hab, k, hk, rfl⟩
      have h1 : S a b k ∈ fins (patterns O) := by
        refine mem_fins.mpr ⟨ZFSet.sep_subset, ((finite_lt_nat b).image fun n ↦
          ZFSet.pair k (c n k)).subset fun y hy ↦ ?_⟩
        obtain ⟨n, -, h2, rfl⟩ := (hS hk).mp hy
        exact ⟨n, h2, rfl⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, empty_mem_fins⟩,
        h1⟩, _, zfNat_mem_omega a, _, zfNat_mem_omega b, hab, k, hk, _, h1, rfl, fun y hy ↦ ?_,
          fun n hn hna ↦ ?_⟩
      · obtain ⟨n, h2, h3, rfl⟩ := (hS hk).mp hy
        exact ⟨_, zfNat_mem_iff.mpr h3, fun h ↦ (zfNat_mem_iff.mp h).not_ge h2, _, hcf hk, rfl,
          ZFSet.sep_subset, fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega b hn)
        exact ⟨_, (hS hk).mpr ⟨n, not_lt.mp fun h ↦ hna (zfNat_mem_iff.mpr h), zfNat_mem_iff.mp hn,
          rfl⟩, _, hcf hk, rfl, ZFSet.sep_subset, fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
  have hst : StemOf z t := ⟨0, by
    have h1 : z ∩ zfNat 0 = ∅ := by
      ext x
      simp [zfNat]
    rw [h1]
    rfl⟩
  obtain ⟨Y, -, hY, hhit⟩ := hgood.exists_shows hK hR hB ⟨ZFSet.sep_subset, fun s Y hY H hH ↦ by
      obtain ⟨rfl, a, b, hab, k, hk, rfl⟩ := hBs.mp hY
      have hk' := union_mem_fins hk hH
      refine ⟨_, hBs.mpr ⟨rfl, a, b, hab, k ∪ H, hk', rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨n, h1, h2, rfl⟩ := (hS hk').mp hy
      refine ⟨_, (hS hk).mpr ⟨n, h1, h2, rfl⟩, k, hk, _, hcf hk, _, hk', _, hcf hk', rfl, rfl, rfl,
        fun x hx ↦ ?_⟩
      rw [ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right hx,
        and_iff_right (ZFSet.mem_union.mpr (.inl hx))]⟩ hz fun H hH ↦ by
    obtain ⟨m, hm⟩ := ((mem_fins.mp hH).2.preimage
      (zfNat_injective.injOn (s := zfNat ⁻¹' {x | x ∈ H}))).bddAbove
    obtain ⟨b, hb⟩ := hff (m + 1)
    have hk : H ∪ zfNat b ∈ fins O := union_mem_fins (mem_fins.mpr
      ⟨fun y hy ↦ hhO ((mem_fins.mp hH).1 hy), (mem_fins.mp hH).2⟩) (mem_fins.mpr
        ⟨fun x hx ↦ hωO (zfNat_subset_omega b hx), finite_zfNat b⟩)
    refine ⟨_, mem_zsect.mpr ⟨t, hst, hBs.mpr ⟨rfl, m + 1, b, hb, _, hk, rfl⟩⟩, fun y hy ↦ ?_⟩
    obtain ⟨n, h1, h2, rfl⟩ := (hS hk).mp hy
    have hnk : zfNat n ∈ H ∪ zfNat b := ZFSet.mem_union.mpr (.inr (zfNat_mem_iff.mpr h2))
    refine ⟨_, hk, _, hcf hk, rfl, fun η hη ↦ ⟨ZFSet.mem_union.mpr (.inl hη), fun h3 ↦ ?_⟩,
      zfNat n, ZFSet.mem_sep.mpr ⟨hnk, rfl⟩, hnk⟩
    have h4 : n ≤ m := hm (show zfNat n ∈ H from (ZFSet.mem_sep.mp h3).2 ▸ hη)
    omega
  obtain ⟨s, -, hY⟩ := mem_zsect.mp hY
  obtain ⟨-, a, b, hab, k, hk, rfl⟩ := hBs.mp hY
  refine ⟨a, b, hab, fun n h1 h2 ↦ ?_⟩
  obtain ⟨k', -, c', -, h3, η, hη, hηδ, i, hi, h4, h5, -⟩ := hhit _ ((hS hk).mpr ⟨n, h1, h2, rfl⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
  obtain rfl := (ZFSet.mem_sep.mp hη).2
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact (he.pair_mem_iff hδ hηδ).mp h4 ▸ h5

/-- It is enough to have, for each sequence of nonempty traces in the model, a good submodel which
contains the sequence. -/
theorem noVanishingTracesIn_of_goodAt (he : IsIndexing (aleph1In N) e)
    (H : ∀ w ∈ N, (∀ j, (row (aleph1In N) w j).Nonempty) →
    (∀ j, IsTraceBy (aleph1In N) e h (row (aleph1In N) w j)) → ∃ (θ K : ZFSet.{u})
      (Z : Set ZFSet.{u}), Model N θ K ∧ Rich (aleph1In N) K ∧ Z.Nonempty ∧ w ∈ K ∧
        GoodAt K Z (aleph1In N) e h (Model.height N K)) : NoVanishingTracesIn N e h :=
  fun w hw h1 h2 ↦
    let ⟨_, _, _, hK, hR, hZ, hwK, hgood⟩ := H w hw h1 h2
    exists_infinite_of_goodAt hK hR hZ he hgood hwK h1 h2

end Sequences

end TopologyByExample.GoodnessModels
