/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3453.Refit

/-!
# A back-and-forth construction in `ℕ → ℕ → Bool`

Let `P ⊆ Z = ℕ → ℕ → Bool` be closed under moves and *countably controlled*: for every countable
`D ⊆ P` there are countably many closed sets, each disjoint from `D`, covering the complement of
`P`. Then for any two countable dense subsets `A`, `B` of `Z` contained in `P` there is a
homeomorphism `h` of `Z` with `h '' P = P` and `h '' A = B`.

This is the statement of Medini's Theorem 7.3 for the h-homogeneous embedding given by moves; the
proof here replaces his Knaster–Reichbach systems by a sequence of homeomorphisms converging
coordinatewise. At each stage we keep a homeomorphism `e` and a closed set `L` on which `e` is
final, with `x ∈ P ↔ e x ∈ P` and `x ∈ A ↔ e x ∈ B` on `L`. Closed sets of the control family are
added to `L` after refitting `e` off `L` (so that near the new points `e` is a move, which
preserves `P` and the countable move-closure of `A ∪ B`); points of `A` are matched with points of
`B` by a flip of finitely many entries inside a small uniform neighbourhood; both steps are
applied to the inverse as well. Points never frozen are sent into the complement of every
control set, hence into `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-! ### Flipping entries inside a uniform neighbourhood -/

/-- Add the pattern `p + b` (entrywise exclusive or) to the points of `U N p`. -/
def flipOn (N : ℕ) (p b : Z) (z : Z) : Z :=
  fun i j ↦ xor (z i j) ((U N p).boolIndicator z && xor (p i j) (b i j))

theorem flipOn_of_not_mem {N : ℕ} {p b z : Z} (hz : z ∉ U N p) : flipOn N p b z = z := by
  funext i j
  simp [flipOn, boolIndicator, hz]

theorem flipOn_mem {N : ℕ} {p b z : Z} (hb : b ∈ U N p) (hz : z ∈ U N p) :
    flipOn N p b z ∈ U N p := by
  intro i hi j hj
  simp [flipOn, boolIndicator, hz, hb i hi j hj, hz i hi j hj]

theorem flipOn_flipOn {N : ℕ} {p b : Z} (hb : b ∈ U N p) (z : Z) :
    flipOn N p b (flipOn N p b z) = z := by
  by_cases hz : z ∈ U N p
  · funext i j
    simp [flipOn, boolIndicator, hz, flipOn_mem hb hz]
  · rw [flipOn_of_not_mem hz, flipOn_of_not_mem hz]

theorem flipOn_self (N : ℕ) (p b : Z) : flipOn N p b p = b := by
  funext i j
  simp [flipOn, boolIndicator, mem_U_self]

theorem continuous_flipOn (N : ℕ) (p b : Z) : Continuous (flipOn N p b) := by
  have hI : Continuous (U N p).boolIndicator :=
    (continuous_boolIndicator_iff_isClopen _).2 (isClopen_U N p)
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  have hc : Continuous fun q : Bool × Bool ↦ xor q.1 (q.2 && xor (p i j) (b i j)) :=
    continuous_of_discreteTopology
  exact hc.comp (((continuous_apply j).comp (continuous_apply i)).prodMk hI)

/-- The flip as a homeomorphism. -/
def flipHomeo (N : ℕ) (p b : Z) (hb : b ∈ U N p) : Z ≃ₜ Z where
  toFun := flipOn N p b
  invFun := flipOn N p b
  left_inv := flipOn_flipOn hb
  right_inv := flipOn_flipOn hb
  continuous_toFun := continuous_flipOn N p b
  continuous_invFun := continuous_flipOn N p b

/-! ### Stages -/

variable {P A B : Set Z}

/-- A stage of the construction: a homeomorphism and a closed set on which it is final. -/
structure Stage (P A B : Set Z) where
  /-- The current homeomorphism. -/
  e : Z ≃ₜ Z
  /-- The frozen set. -/
  L : Set Z
  closed : IsClosed L
  hP : ∀ x ∈ L, (x ∈ P ↔ e x ∈ P)
  hAB : ∀ x ∈ L, (x ∈ A ↔ e x ∈ B)

/-- `t` extends `s` at depth `n`. -/
structure Extends (n : ℕ) (s t : Stage P A B) : Prop where
  sub : s.L ⊆ t.L
  eq : ∀ x ∈ s.L, t.e x = s.e x
  near : ∀ x, t.e x ∈ U n (s.e x)
  near_symm : ∀ y, t.e.symm y ∈ U n (s.e.symm y)

theorem Extends.refl (n : ℕ) (s : Stage P A B) : Extends n s s :=
  ⟨subset_rfl, fun _ _ ↦ rfl, fun _ ↦ mem_U_self _ _, fun _ ↦ mem_U_self _ _⟩

theorem Extends.trans {n : ℕ} {s t u : Stage P A B} (h₁ : Extends n s t) (h₂ : Extends n t u) :
    Extends n s u :=
  ⟨h₁.sub.trans h₂.sub, fun x hx ↦ (h₂.eq x (h₁.sub hx)).trans (h₁.eq x hx),
    fun x ↦ mem_U_trans (h₁.near x) (h₂.near x),
    fun y ↦ mem_U_trans (h₁.near_symm y) (h₂.near_symm y)⟩

theorem Extends.image_subset {n : ℕ} {s t : Stage P A B} (h : Extends n s t) :
    s.e '' s.L ⊆ t.e '' t.L := by
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x, h.sub hx, h.eq x hx⟩

/-- The inverse stage. -/
def Stage.flip (s : Stage P A B) : Stage P B A where
  e := s.e.symm
  L := s.e '' s.L
  closed := s.e.isClosedMap _ s.closed
  hP := by
    rintro _ ⟨x, hx, rfl⟩
    rw [s.e.symm_apply_apply]
    exact (s.hP x hx).symm
  hAB := by
    rintro _ ⟨x, hx, rfl⟩
    rw [s.e.symm_apply_apply]
    exact (s.hAB x hx).symm

theorem Extends.flip {n : ℕ} {s t : Stage P A B} (h : Extends n s t) :
    Extends n s.flip t.flip := by
  refine ⟨h.image_subset, ?_, h.near_symm, h.near⟩
  rintro _ ⟨x, hx, rfl⟩
  change t.e.symm (s.e x) = s.e.symm (s.e x)
  have h' := t.e.symm_apply_apply x
  rw [h.eq x hx] at h'
  rw [h', s.e.symm_apply_apply]

theorem Extends.of_flip_flip {n : ℕ} {s : Stage P A B} {t : Stage P A B}
    (h : Extends n s.flip.flip t) : Extends n s t := by
  have hL : s.flip.flip.L = s.L := s.e.symm_image_image s.L
  have he : ∀ x, s.flip.flip.e x = s.e x := fun _ ↦ rfl
  refine ⟨hL ▸ h.sub, fun x hx ↦ ?_, fun x ↦ ?_, fun y ↦ ?_⟩
  · rw [h.eq x (hL ▸ hx), he]
  · rw [← he]; exact h.near x
  · exact h.near_symm y

/-! ### The steps -/

section Steps

variable {D : Set Z} (hPm : ∀ qs ps z, z ∈ P → move qs ps z ∈ P)
  (hDm : ∀ qs ps z, z ∈ D → move qs ps z ∈ D)

include hPm hDm

/-- Freeze a closed set disjoint from the move-closed set `D ⊇ A ∪ B`. -/
theorem exists_freeze (hAD : A ⊆ D) (hBD : B ⊆ D) (s : Stage P A B) (n : ℕ) {K : Set Z}
    (hK : IsClosed K) (hKD : Disjoint K D) : ∃ t, Extends n s t ∧ K ⊆ t.L := by
  obtain ⟨e', h₁, h₂, h₃, h₄⟩ := exists_refit s.e s.closed n
  have hnew : ∀ x ∈ K, x ∉ s.L → (x ∈ P ↔ e' x ∈ P) ∧ (x ∈ A ↔ e' x ∈ B) := by
    intro x hxK hxL
    obtain ⟨qs, ps, hx, hex⟩ := h₄ x hxL
    have hback : move ps qs (e' x) = x := by rw [hex, move_move hx]
    refine ⟨⟨fun h ↦ hex ▸ hPm qs ps x h, fun h ↦ hback ▸ hPm ps qs _ h⟩, ?_⟩
    have hxD : x ∉ D := disjoint_left.1 hKD hxK
    refine ⟨fun h ↦ absurd (hAD h) hxD, fun h ↦ ?_⟩
    exact absurd (hback ▸ hDm ps qs _ (hBD h)) hxD
  refine ⟨⟨e', s.L ∪ K, s.closed.union hK, ?_, ?_⟩, ⟨subset_union_left, h₁, h₂, h₃⟩,
    subset_union_right⟩
  · intro x hx
    by_cases hxL : x ∈ s.L
    · rw [h₁ x hxL]; exact s.hP x hxL
    · exact (hnew x (hx.resolve_left hxL) hxL).1
  · intro x hx
    by_cases hxL : x ∈ s.L
    · rw [h₁ x hxL]; exact s.hAB x hxL
    · exact (hnew x (hx.resolve_left hxL) hxL).2

/-- Freeze a closed set on the image side. -/
theorem exists_freeze_image (hAD : A ⊆ D) (hBD : B ⊆ D) (s : Stage P A B) (n : ℕ)
    {K : Set Z} (hK : IsClosed K) (hKD : Disjoint K D) :
    ∃ t, Extends n s t ∧ K ⊆ t.e '' t.L := by
  obtain ⟨t, ht, hKt⟩ := exists_freeze hPm hDm hBD hAD s.flip n hK hKD
  refine ⟨t.flip, ht.flip.of_flip_flip, ?_⟩
  change K ⊆ t.e.symm '' (t.e '' t.L)
  rw [show t.e.symm '' (t.e '' t.L) = t.L from t.e.symm_image_image t.L]
  exact hKt

end Steps

/-- Match a point of `A` with a point of `B`. -/
theorem exists_forth (hA : A ⊆ P) (hB : B ⊆ P) (hBd : Dense B) (s : Stage P A B) (n : ℕ)
    {a : Z} (ha : a ∈ A) : ∃ t, Extends n s t ∧ a ∈ t.L := by
  by_cases haL : a ∈ s.L
  · exact ⟨s, Extends.refl n s, haL⟩
  have hO : IsOpen ((s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a) :=
    (s.e.isClosedMap _ s.closed).isOpen_compl.inter ((isOpen_U n a).preimage s.e.symm.continuous)
  have hea : s.e a ∈ (s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a := by
    refine ⟨fun ⟨x, hx, hxa⟩ ↦ haL (s.e.injective hxa ▸ hx), ?_⟩
    rw [mem_preimage, s.e.symm_apply_apply]
    exact mem_U_self _ _
  obtain ⟨N, hN⟩ := exists_U_subset hO hea
  set N' := max N n
  have hW : U N' (s.e a) ⊆ (s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a :=
    (U_mono (le_max_left _ _) _).trans hN
  obtain ⟨b, hbW, hbB⟩ := hBd.inter_open_nonempty _ (isOpen_U N' (s.e a))
    ⟨_, mem_U_self _ _⟩
  let τ := flipHomeo N' (s.e a) b hbW
  have hτ : ∀ z, τ z = flipOn N' (s.e a) b z := fun _ ↦ rfl
  have hτs : ∀ z, τ.symm z = flipOn N' (s.e a) b z := fun _ ↦ rfl
  have hfix : ∀ x ∈ s.L, τ (s.e x) = s.e x := fun x hx ↦
    flipOn_of_not_mem fun h ↦ (hW h).1 ⟨x, hx, rfl⟩
  have hab : τ (s.e a) = b := flipOn_self _ _ _
  have hcl : IsClosed (insert a s.L) := by
    rw [insert_eq]
    exact isClosed_singleton.union s.closed
  refine ⟨⟨s.e.trans τ, insert a s.L, hcl, ?_, ?_⟩, ⟨subset_insert _ _, ?_, ?_, ?_⟩,
    mem_insert _ _⟩
  · rintro x (rfl | hx)
    · change x ∈ P ↔ τ (s.e x) ∈ P
      rw [hab]
      exact ⟨fun _ ↦ hB hbB, fun _ ↦ hA ha⟩
    · change x ∈ P ↔ τ (s.e x) ∈ P
      rw [hfix x hx]
      exact s.hP x hx
  · rintro x (rfl | hx)
    · change x ∈ A ↔ τ (s.e x) ∈ B
      rw [hab]
      exact ⟨fun _ ↦ hbB, fun _ ↦ ha⟩
    · change x ∈ A ↔ τ (s.e x) ∈ B
      rw [hfix x hx]
      exact s.hAB x hx
  · exact fun x hx ↦ hfix x hx
  · intro x
    change τ (s.e x) ∈ U n (s.e x)
    rw [hτ]
    by_cases hx : s.e x ∈ U N' (s.e a)
    · have h₁ := U_mono (le_max_right N n) _ (flipOn_mem hbW hx)
      exact mem_U_trans (mem_U_comm.1 (U_mono (le_max_right N n) _ hx)) h₁
    · rw [flipOn_of_not_mem hx]
      exact mem_U_self _ _
  · intro y
    change s.e.symm (τ.symm y) ∈ U n (s.e.symm y)
    rw [hτs]
    by_cases hy : y ∈ U N' (s.e a)
    · have h₁ : s.e.symm (flipOn N' (s.e a) b y) ∈ U n a := (hW (flipOn_mem hbW hy)).2
      have h₂ : s.e.symm y ∈ U n a := (hW hy).2
      exact mem_U_trans (mem_U_comm.1 h₂) h₁
    · rw [flipOn_of_not_mem hy]
      exact mem_U_self _ _

/-- Match a point of `B` with a point of `A`. -/
theorem exists_back (hA : A ⊆ P) (hB : B ⊆ P) (hAd : Dense A) (s : Stage P A B) (n : ℕ)
    {b : Z} (hb : b ∈ B) : ∃ t, Extends n s t ∧ b ∈ t.e '' t.L := by
  obtain ⟨t, ht, hbt⟩ := exists_forth hB hA hAd s.flip n hb
  refine ⟨t.flip, ht.flip.of_flip_flip, ?_⟩
  change b ∈ t.e.symm '' (t.e '' t.L)
  rw [show t.e.symm '' (t.e '' t.L) = t.L from t.e.symm_image_image t.L]
  exact hbt

/-! ### Coordinatewise limits -/

theorem stable {f : ℕ → Z → Z} (hf : ∀ k x, f (k + 1) x ∈ U k (f k x)) (x : Z) (i j : ℕ) :
    ∀ m, max i j + 1 ≤ m → f m x i j = f (max i j + 1) x i j := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [← ih]
    exact hf m x i (by omega) j (by omega)

/-- The coordinatewise limit of a sequence of homeomorphisms whose coordinates, and those of their
inverses, settle uniformly. -/
theorem exists_limit (f : ℕ → Z ≃ₜ Z) (hf : ∀ k x, f (k + 1) x ∈ U k (f k x))
    (hfs : ∀ k y, (f (k + 1)).symm y ∈ U k ((f k).symm y)) :
    ∃ h : Z ≃ₜ Z, ∀ x i j m, max i j + 1 ≤ m → h x i j = f m x i j := by
  let F (g : ℕ → Z ≃ₜ Z) (x : Z) : Z := fun i j ↦ g (max i j + 1) x i j
  have hcont (g : ℕ → Z ≃ₜ Z) : Continuous (F g) :=
    continuous_pi fun i ↦ continuous_pi fun j ↦
      (continuous_apply j).comp ((continuous_apply i).comp (g _).continuous)
  -- `F g` inverts `F (symm ∘ g)` when both settle
  have hinv : ∀ g : ℕ → Z ≃ₜ Z, (∀ k x, g (k + 1) x ∈ U k (g k x)) →
      (∀ k y, (g (k + 1)).symm y ∈ U k ((g k).symm y)) →
      ∀ y, F g (F (fun k ↦ (g k).symm) y) = y := by
    intro g hg hgs y
    funext i j
    set N := max i j + 1
    obtain ⟨M, hM⟩ := exists_U_subset
      ((isOpen_discrete {g N (F (fun k ↦ (g k).symm) y) i j}).preimage
        ((continuous_apply j).comp ((continuous_apply i).comp (g N).continuous)))
      (mem_singleton _)
    have hclose : (g (max M N)).symm y ∈ U M (F (fun k ↦ (g k).symm) y) := by
      intro i' hi' j' hj'
      exact stable (f := fun k ↦ (g k).symm) hgs y i' j' _ (by omega)
    have h₁ := hM hclose
    simp only [mem_preimage, mem_singleton_iff, Function.comp_apply] at h₁
    change g N (F (fun k ↦ (g k).symm) y) i j = y i j
    rw [← h₁, ← stable (f := fun k ↦ g k) hg _ i j (max M N) (le_max_right _ _),
      Homeomorph.apply_symm_apply]
  have hsymm : ∀ k, ((fun k ↦ (f k).symm) k).symm = f k := fun k ↦ Homeomorph.symm_symm _
  let h : Z ≃ₜ Z :=
    { toFun := F f
      invFun := F fun k ↦ (f k).symm
      left_inv := fun x ↦ by
        have := hinv (fun k ↦ (f k).symm) hfs (by simpa only [hsymm] using hf) x
        simpa only [hsymm] using this
      right_inv := hinv f hf hfs
      continuous_toFun := hcont f
      continuous_invFun := hcont fun k ↦ (f k).symm }
  exact ⟨h, fun x i j m hm ↦ (stable (f := fun k ↦ f k) hf x i j m hm).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453
